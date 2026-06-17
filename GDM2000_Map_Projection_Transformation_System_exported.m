classdef GDM2000_Map_Projection_Transformation_System_exported < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                 matlab.ui.Figure
        GDM2000MapProjectionTransformationSystemRSOCassiniSoldnerLabel  matlab.ui.control.Label
        StateZoneDropDown        matlab.ui.control.DropDown
        StateZoneDropDownLabel   matlab.ui.control.Label
        NField                   matlab.ui.control.NumericEditField
        NorthingEditFieldLabel   matlab.ui.control.Label
        EField                   matlab.ui.control.NumericEditField
        EastingEditFieldLabel    matlab.ui.control.Label
        LongitudeField           matlab.ui.control.NumericEditField
        LongitudeEditFieldLabel  matlab.ui.control.Label
        LatitudeField            matlab.ui.control.NumericEditField
        LatitudeEditFieldLabel   matlab.ui.control.Label
        TransformationDropDown   matlab.ui.control.DropDown
        DhhghfLabel              matlab.ui.control.Label
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 100 701 506];
            app.UIFigure.Name = 'MATLAB App';
            app.UIFigure.Theme = 'light';

            % Create DhhghfLabel
            app.DhhghfLabel = uilabel(app.UIFigure);
            app.DhhghfLabel.FontSize = 14;
            app.DhhghfLabel.FontWeight = 'bold';
            app.DhhghfLabel.Position = [53 405 161 22];
            app.DhhghfLabel.Text = 'Select Transformation :';

            % Create TransformationDropDown
            app.TransformationDropDown = uidropdown(app.UIFigure);
            app.TransformationDropDown.Items = {'GDM2000 - RSO', 'RSO - GDM2000', 'GDM2000 - CASSINI', 'CASSINI - GDM2000'};
            app.TransformationDropDown.FontSize = 14;
            app.TransformationDropDown.BackgroundColor = [0.5804 0.8353 0.9216];
            app.TransformationDropDown.Position = [221 405 239 22];
            app.TransformationDropDown.Value = 'GDM2000 - RSO';

            % Create LatitudeEditFieldLabel
            app.LatitudeEditFieldLabel = uilabel(app.UIFigure);
            app.LatitudeEditFieldLabel.Position = [54 361 92 22];
            app.LatitudeEditFieldLabel.Text = 'Latitude :';

            % Create LatitudeField
            app.LatitudeField = uieditfield(app.UIFigure, 'numeric');
            app.LatitudeField.ValueDisplayFormat = '%.8f';
            app.LatitudeField.AllowEmpty = 'on';
            app.LatitudeField.Position = [163 361 135 22];
            app.LatitudeField.Value = [];

            % Create LongitudeEditFieldLabel
            app.LongitudeEditFieldLabel = uilabel(app.UIFigure);
            app.LongitudeEditFieldLabel.Position = [53 330 92 22];
            app.LongitudeEditFieldLabel.Text = 'Longitude :';

            % Create LongitudeField
            app.LongitudeField = uieditfield(app.UIFigure, 'numeric');
            app.LongitudeField.ValueDisplayFormat = '%.8f';
            app.LongitudeField.AllowEmpty = 'on';
            app.LongitudeField.Position = [162 330 135 22];
            app.LongitudeField.Value = [];

            % Create EastingEditFieldLabel
            app.EastingEditFieldLabel = uilabel(app.UIFigure);
            app.EastingEditFieldLabel.Position = [350 361 92 22];
            app.EastingEditFieldLabel.Text = 'Easting:';

            % Create EField
            app.EField = uieditfield(app.UIFigure, 'numeric');
            app.EField.ValueDisplayFormat = '%.3f';
            app.EField.AllowEmpty = 'on';
            app.EField.Position = [459 361 135 22];
            app.EField.Value = [];

            % Create NorthingEditFieldLabel
            app.NorthingEditFieldLabel = uilabel(app.UIFigure);
            app.NorthingEditFieldLabel.Position = [350 330 92 22];
            app.NorthingEditFieldLabel.Text = 'Northing :';

            % Create NField
            app.NField = uieditfield(app.UIFigure, 'numeric');
            app.NField.ValueDisplayFormat = '%.3f';
            app.NField.AllowEmpty = 'on';
            app.NField.Position = [459 330 135 22];
            app.NField.Value = [];

            % Create StateZoneDropDownLabel
            app.StateZoneDropDownLabel = uilabel(app.UIFigure);
            app.StateZoneDropDownLabel.HorizontalAlignment = 'right';
            app.StateZoneDropDownLabel.Position = [344 298 77 22];
            app.StateZoneDropDownLabel.Text = 'State / Zone :';

            % Create StateZoneDropDown
            app.StateZoneDropDown = uidropdown(app.UIFigure);
            app.StateZoneDropDown.Items = {'JOHOR', 'MELAKA', 'NEGERI SEMBILAN', 'SELANGOR', 'KUALA LUMPUR', 'PUTRAJAYA', 'PAHANG', 'TERENGGANU', 'KELANTAN', 'PERAK', 'PERLIS', 'PENANG'};
            app.StateZoneDropDown.Position = [460 298 135 22];
            app.StateZoneDropDown.Value = 'JOHOR';

            % Create GDM2000MapProjectionTransformationSystemRSOCassiniSoldnerLabel
            app.GDM2000MapProjectionTransformationSystemRSOCassiniSoldnerLabel = uilabel(app.UIFigure);
            app.GDM2000MapProjectionTransformationSystemRSOCassiniSoldnerLabel.HorizontalAlignment = 'center';
            app.GDM2000MapProjectionTransformationSystemRSOCassiniSoldnerLabel.FontName = 'Times New Roman';
            app.GDM2000MapProjectionTransformationSystemRSOCassiniSoldnerLabel.FontSize = 20;
            app.GDM2000MapProjectionTransformationSystemRSOCassiniSoldnerLabel.FontWeight = 'bold';
            app.GDM2000MapProjectionTransformationSystemRSOCassiniSoldnerLabel.Position = [62 442 580 49];
            app.GDM2000MapProjectionTransformationSystemRSOCassiniSoldnerLabel.Text = {'GDM2000 Map Projection Transformation System'; '(RSO & Cassini-Soldner)'};

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = GDM2000_Map_Projection_Transformation_System_exported

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end
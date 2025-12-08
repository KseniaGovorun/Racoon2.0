// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "./application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
eagerLoadControllersFrom("controllers", application)

import AiGeneratorController from "./ai_generator_controller"
import ImageUploadController from "./image_upload_controller"

application.register("ai-generator", AiGeneratorController)
application.register("image-upload", ImageUploadController)

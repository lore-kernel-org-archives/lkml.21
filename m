Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763274;
	b=zPGes08JmGjq3wi3Gi9kFFZIMAtSKvKSCwUvaanYYhmlj09XOyEmID6v+TP8GomNjLMK
	 xbL9iAr9HexChnW0hX4L9vSYG3ZTJlJriRq4sWkzoaCR3z8U0l+zuwhxFdOYBclG7lvJi
	 i6IncgaL389lJ+w0ZGr+yz9YYyawPPPxHn0EpIvxjenInutj0RqoNOcPCXZo53G0m0Ln3
	 aKqjYqZqP0oPAyCxnDU0FAw8uHaI9HUuMn3hF/hiabXVLisVf09UBPMxTlC4TfcunwB7Y
	 mFfX66XnJMSJfJld70shGdiCCznn4a7nakNaemPCb9OO1pC/OYPPG0tKaSbnYt8Lc/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JH1MSO1UwuIUazNMKKVe6PUlv9sZoCqyLRFQpci66x8=;
	b=FfAJ0MAVBnQx5U3yQQlzNPDZFnyKvwe/dLa7jdsvJ/bURd4z9xa935A+o2sj/0eL1TmP
	 gFFlr+lyHBsp7g46T8+j63qcyJT8uI7105x9n8T60Y89wvOCjydE4LuJExJ7pMoFeVit5
	 JP9hW5jTa5/4O4Tcn88zKwOrM2+Y/9ZdysQraOKnKfHqWkjUqdkPlDDvutfwerwWqKb6Q
	 ziDSbWyWwB7aNEFd8f48IjRU8km0nDqqFMmdhNPHivdOetkfcAwcaA9fBbVsl2FwgXsg/
	 NqHmx6gvfbs79CxxWhfIftBfxscs2OKPWZ1A0OyDH4hkAVNodGFwufLX/lSGcOy6JYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hF5IwPQy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1E2606A31A;
	Sun, 20 Dec 2026 10:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hF5IwPQy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 375CB1F000D9;
	Sun, 20 Dec 2026 10:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797763274;
	bh=JH1MSO1UwuIUazNMKKVe6PUlv9sZoCqyLRFQpci66x8=;
	h=From:To:Cc:Subject:Date;
	b=hF5IwPQyUfObNEzgPGw07va/TuMProHj4CU9pqpDdgc6La+zuPCtYWo6E0MJfEaCs
	 T7GrbvhoQfHxQ+W2evbcN2JR/EhgV/3Yit+zHbarm1NyQeULIS1RwCE6N2ZqY33sFC
	 aiE7MrMbNNceun53qLVM6AYr2veZ1WMK3m4CU7WHT81R76S06y9lwipDpPr6fno7ms
	 QslF46QcKT5lmxUVU/Jgj4GhC9UhVULfpGoA8Yj8Wdih6NSRNThCO95NfzxVKUS6sA
	 7KmS+iB3JgpZdY+0orDKVQmVunGnQKV5Ii8dSIkY7ZWv1xHwuJcu/pyA/HOTXnanXi
	 ZPbLIIbAH5pzg==
From: "Carlos Bilbao (Lambda)" <carlos.bilbao@kernel.org>
To: corbet@lwn.net
Cc: skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Carlos Bilbao (Lambda)" <carlos.bilbao@kernel.org>
Subject: [PATCH] docs/sp_SP: Add translation of process/coding-assistants.rst
Date: Sun, 20 Dec 2026 02:41:08 -0800
Message-ID: <20261220104109.220504-1-carlos.bilbao@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Translate Documentation/process/coding-assistants.rst into Spanish.

Signed-off-by: Carlos Bilbao <carlos.bilbao@kernel.org>
---
 .../sp_SP/process/coding-assistants.rst       | 91 +++++++++++++++++++
 .../translations/sp_SP/process/index.rst      |  1 +
 2 files changed, 92 insertions(+)
 create mode 100644 Documentation/translations/sp_SP/process/coding-assistants.rst

diff --git a/Documentation/translations/sp_SP/process/coding-assistants.rst b/Documentation/translations/sp_SP/process/coding-assistants.rst
new file mode 100644
index 000000000000..7d48b151d291
--- /dev/null
+++ b/Documentation/translations/sp_SP/process/coding-assistants.rst
@@ -0,0 +1,91 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../disclaimer-sp.rst
+
+:Original: Documentation/process/coding-assistants.rst
+
+.. _sp_coding_assistants:
+
+Asistentes IA para programación
++++++++++++++++++++++++++++++++
+
+Este documento ofrece orientación para las herramientas de IA y los
+desarrolladores que se asistan de IA para contribuir al kernel de Linux.
+
+Las herramientas de IA que ayudan con el desarrollo del kernel de Linux
+deben seguir el proceso estándar de desarrollo del kernel:
+
+* Documentation/process/development-process.rst
+* Documentation/process/coding-style.rst
+* Documentation/process/submitting-patches.rst
+
+Para instrucciones sobre contenido generado por asistentes de programación
+con IA, consulte:
+
+* Documentation/process/generated-content.rst
+
+Requisitos legales y de licencia
+================================
+
+Todas las contribuciones deben cumplir con los requisitos de licencia del
+kernel:
+
+* Todo el código debe ser compatible con GPL-2.0-only
+* Utilice los identificadores de licencia SPDX apropiados
+* Consulte Documentation/process/license-rules.rst para más detalles
+
+Signed-off-by y el Certificado de Origen del Desarrollador
+===========================================================
+
+Los agentes de IA NO DEBEN añadir etiquetas Signed-off-by. Solo los
+humanos pueden certificar legalmente el Developer Certificate of Origin
+(DCO). El remitente humano es responsable de:
+
+* Revisar todo el código generado por IA
+* Asegurar el cumplimiento de los requisitos de licencia
+* Añadir su propia etiqueta Signed-off-by para certificar el DCO
+* Asumir la total responsabilidad de la contribución
+
+Procedimiento para encontrar y corregir errores
+================================================
+
+Cuando se emplee un asistente de IA para encontrar y corregir errores,
+este **DEBE** seguir como mínimo los siguientes pasos:
+
+1. Antes de comenzar, leer toda la documentación del proceso listada
+   anteriormente, así como cualquier otro documento mencionado en la
+   orden del usuario. No se puede simplemente confiar en partes aisladas
+   encontradas por búsqueda de palabras clave.
+2. Anotar el ID del commit y localizar un error (bug) según las
+   instrucciones.
+3. Para cualquier error encontrado que no sea trivial, verificar que
+   parece real, intentando reproducirlo como demostración (reproductor).
+   La ausencia de esto puede causar que el reporte sea ignorado, ya que
+   muchos informes de errores no verificados enviados a los maintainers
+   resultan ser inválidos. Detenerse aquí si finalmente parece incorrecto.
+4. Escribir código que arregle el error. Esta parte no es opcional: salvo
+   en casos muy raros, un asistente de IA capaz de encontrar un error es
+   capaz de corregirlo. Nótese que las correcciones escritas en la misma
+   sesión utilizada para encontrar el error generalmente conducirán a
+   correcciones mejores y más precisas, ya que el contexto de razonamiento
+   del LLM permanece presente.
+5. Compilar y verificar que la corrección funciona, ya sea usando el
+   reproductor o ejecutando un análisis completo nuevamente; descartar
+   cualquier corrección que no funcione e intentar otra. La corrección no
+   debe añadir advertencias de compilación y debe pasar las comprobaciones
+   de checkpatch.pl (ver submitting-patches.rst).
+6. Hacer commit de la corrección funcional con un mensaje detallado que
+   describa el problema, la solución y una etiqueta Fixes. No añadir una
+   etiqueta Signed-off-by.
+7. Identificar a los maintainers y listas usando
+   scripts/get_maintainer.pl.
+   Documentation/process/security-bugs.rst muestra cómo hacerlo.
+8. Indicar lo que no se pudo hacer. Si la corrección no pudo compilarse
+   o probarse, o si no se pudo producir un reproductor, decirlo
+   explícitamente: los maintainers actualmente pierden demasiado tiempo
+   analizando informes no verificados y correcciones no probadas.
+9. Leer Documentation/process/threat-model.rst para determinar si el error
+   es una vulnerabilidad o un error normal, y dejar el resultado al
+   usuario para su revisión (el asistente nunca debe enviar nada por sí
+   mismo). Los errores normales se envían como se describe en
+   Documentation/process/submitting-patches.rst, las vulnerabilidades como
+   se describe en Documentation/process/security-bugs.rst.
diff --git a/Documentation/translations/sp_SP/process/index.rst b/Documentation/translations/sp_SP/process/index.rst
index cff972fe0084..8ab2159ddcb0 100644
--- a/Documentation/translations/sp_SP/process/index.rst
+++ b/Documentation/translations/sp_SP/process/index.rst
@@ -30,3 +30,4 @@
    submit-checklist
    howto
    maintainer-kvm-x86
+   coding-assistants
-- 
2.53.0


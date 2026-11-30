Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032250;
	b=f/hi6tLN65I0Yi6h5XJfE5NcFk8LpAaerMPSK9KKOcKzmIXAHQrhiaVetX1i+3bBrItU
	 raabxCnXxVSk78SWWN/11cwRH98l/Sx4Bx7uzBWd7D/dkaCe4iyrox+DlQaM3+anpwNfk
	 nZUPzRO8aDWNfGveVKkTy9fAJtwPJa4WdpqUiMW6EwTo8n8N4NDIHaIdYm3oYR6ilg+oS
	 J1GSPGGBgOSftTVSZfvuqD8C04w8h4IpbO1bOf3IwVb0I1ax4OIlchZGNFpoiYn0WI0eE
	 Ic5DRUJd9S8kVeZGt6gvA4FJo2RCZE1uLoPG9RT7gJLt8XrQMudKA09tc23xdHC6htw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rmOusNq18odZn0kZwpkQGx5AGJw94BJ71Egxa9Xx4xA=;
	b=MUJOx0cGzHYQsrQ2jxMgeiH4iphCR60deGEPM/coc2l58EgPw8mcrxBjxPGtnCnSDWGK
	 qZkXWDEsuhjcr6/gEvR/vgnQ7IokCUvHi6a+z4MehC3fj4HjI7Efg8J4m49XNEy+MTs+b
	 LzGxSZl5rSJ/+xbEq1q7uC3TBOaws0Atw6wkYYRT1PdNNPO9FtRAc1O4fJiQF5SwIz8Ss
	 neOeJGoddXK57h0tt2gNsTE4D7HhwAw8OktHV1n1YBxJfAjQaABhajWAvx8G6+0lpebzE
	 H7Bu7Ecg5wYr+iCv42lFbD0BoAmfYJrOMD45DQCJHMsT86ilKTTDfpUmi4eLj4K2jCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkYcq1y9;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63213606A6AA
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63213606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkYcq1y9
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so92918915e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032249; x=1796637049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmOusNq18odZn0kZwpkQGx5AGJw94BJ71Egxa9Xx4xA=;
        b=pkYcq1y9GHRe/MrMEGzZzga3KpMn/uEcGpx05nkqAIkehukWk+uC0ys8hAAcJE5fRh
         BchgRiOfN3eCm4FdHzlYxHXFvJrBLxpbOazQuavY6ycwpOQKeXQLfTbi2EzJOqECWnXw
         fWhFis8w513F01y8giAbSFZCobtm4o3uk0BL4F6G9+ahoE7YoplUHL364CjJ0c78CzsC
         yu9mzFofow3KV39CSfOPcjWpSCJNhM72MvEHlDltJR6t75VUOP+kWNm0V3HQY0hUxLFJ
         TEoaSByddQKaC+/BKEPDCVYsLqyfiwqKP/76t7dCMmEFdh7Shh849aVfn9pTvxS4ufNy
         babg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032249; x=1796637049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rmOusNq18odZn0kZwpkQGx5AGJw94BJ71Egxa9Xx4xA=;
        b=tVcDofncjFTPv5myfaA6JEXRmCJkdLpZ0d+cTpSj6ERXar9bWbW84PCUB83cPdmerE
         kBp69/CTEa/gu3mtr1lr6DtOAh1TYft7cf987oT6JUVEP5FMFuY+6TJspdsz96htjWAY
         I7TPk1fi20c41TscbsfKk7tAxORzFJhrctZnFqQnUl1ssv+aIqOfe5IUniWIRz6cxaCp
         FwvEkCbBBEDSiqm93KzGK5OttIQ0hTgjIbzD3QVCszs4yCD4mb2DTE/G8IC8lSBBJ1Zd
         jkC8REGcZnb5pjbn/QU23raJ18eY5uMvQwU+S/YtVWuXYp5OvVAda3an+AZCnFGIJ3uX
         sI+g==
X-Forwarded-Encrypted: i=1; AL+hErHqYCSHV/RBhWc5qgAVaNUfKBI2t5iDK35GnABH+5jvl8Jge7m5xgxR08So0TzpiyFNk4kCdLOS5RzDM64=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uEEau2221eARaZ/0mbEz878VLUKt+u3DhpiYfWA5z67bgu5SR
	4MztFRJKW0dZgYt3bXZssBMhFZOWzxS27SZlWpvUcemN3VcEPn0XqA79IZ6FNQLt
X-Gm-Gg: AZFdTZcaf+GCLKXalLhCNyz/YRvs5uJ8Ov3E0B6t7J0BAj0tNBit2DUs2RYUSQ5hBIA
	fZD/c+syZwOBLgT/iYi+FZjdVDKzIiIS5afUcxofUauSaQTtxYMLpM7vGPRpMPBamtVX1OP0KdJ
	2EjgkY5B/qTKTC+MfGt7YbLQU8k4JSPCtfDnZIrNf+TSJe17mB6MPNvYc/7EcAxS7Vj1yaLepEd
	oLtkq4ZTeMeea02IestrxrOy4v2ZSqnWFw/XNy+TYt1rzcn5qfsvGd543/7g2X3O7wk7k/3rcmM
	cYv9jjDJnj+QassjP9ZuubDTDN/QiQPds8aWkdhhB5jgP59GTDCDSdcTxgR5gtI+T2Wb3WhPfmx
	dqT96ZnDl31ioOOLY329V34SWfD8oIfFjgtvQJvC1SQjeW3uALG1pI8tLZIosWEl4JKxMTFQxRv
	b751tqPmWqqTfTAoVKYWoF9203NoX0KISG9hqTfxAoxsWxTWgTpWRXPq30yr/ZjnuwdN/vOzhlB
	B15BLKnlg30gzekaooY8clYuehyNgkBZgI2aCeMxlHAoJRx2kC/LdGE5rEeMf51BjIeTzNAnhqz
	Ds3OAqygb5ZJzbCIrSH0Z64RrdR7eGtIExU6ylC/uG9fEUOp2rUXav6nfS9TEDlalLuhKQFzBcT
	HIAlihCLs18wfapuvLqIl5Mbl2fdMfab9/8ftmY1R/fHVo0oO3almEWk+n7ERNKwXsIjECQlhpc
	zAl9QWWXN5O9dZLfI23F2VMtrddBCZj7XSYC+o6cGetaMyOJaK6+zYwPy/dm73d31Yi+cHDU5Dh
	A==
X-Received: by 2002:a05:600c:4e87:b0:4a3:59c9:a758 with SMTP id 5b1f17b1804b1-4bb88922c81mr646594165e9.32.1796032248729;
        Mon, 30 Nov 2026 01:50:48 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm59591566f8f.34.2026.11.30.01.50.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:50:48 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 5/9] dt-bindings: net: wireless: add QCA6006 binding
Date: Mon, 30 Nov 2026 10:50:38 +0100
Message-ID: <20261130095042.41330-6-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
References: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Describe the QCA6006 (AR6006 hw1.1) USB wireless chip as a USB device
node, so a board can give it a MAC address and an ieee80211-freq-limit.
The Xiaomi AIoT AC2350 router needs both. Its QCA6006 has only a
2.4 GHz front end, and its board data carries the Atheros default MAC
address.

The compatible follows usb-device.yaml, with VID and PID in lower case
and leading zeroes suppressed. The common wireless properties come
from wireless-controller.yaml.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 .../bindings/net/wireless/qcom,qca6006.yaml   | 56 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 57 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml
new file mode 100644
index 000000000..3f727c368
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/qcom,qca6006.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Atheros QCA6006 USB wireless chip
+
+maintainers:
+  - Josef Schlehofer <pepe.schlehofer@gmail.com>
+
+description:
+  The QCA6006 (AR6006 hw1.1) is a wireless chip connected over USB. The
+  node describes the USB device on the port of its hub.
+
+allOf:
+  - $ref: /schemas/usb/usb-device.yaml#
+  - $ref: wireless-controller.yaml#
+
+properties:
+  compatible:
+    const: usbcf3,9372  # QCA6006 (AR6006 hw1.1)
+
+  nvmem-cells:
+    maxItems: 1
+    description: Reference to an nvmem node for the MAC address
+
+  nvmem-cell-names:
+    items:
+      - const: mac-address
+
+required:
+  - compatible
+  - reg
+
+dependentRequired:
+  nvmem-cells: [nvmem-cell-names]
+  nvmem-cell-names: [nvmem-cells]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "usbcf3,9372";
+            reg = <1>;
+            ieee80211-freq-limit = <2400000 2483000>;
+            local-mac-address = [02 00 00 00 00 01];
+        };
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index deb787820..7b9e18566 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4384,6 +4384,7 @@ ATHEROS ATH6KL WIRELESS DRIVER
 L:	linux-wireless@vger.kernel.org
 S:	Orphan
 W:	https://wireless.docs.kernel.org/en/latest/en/users/drivers/ath6kl.html
+F:	Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml
 F:	drivers/net/wireless/ath/ath6kl/
 
 ATI_REMOTE2 DRIVER
-- 
2.54.0 (Apple Git-157)


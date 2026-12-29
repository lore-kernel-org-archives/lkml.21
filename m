Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535897;
	b=1jfQsaFM/KQcNcmnB4uY3gmeKe7W5Ofv2Dwvx5gCNcNZl31jT9JhlV+IUYLzHHte/OQS
	 DhKjCHRbsYp6PKhS0EpmEb+N0U312dutu9q3w1/67d+4JwrJUJGUHd48QVfwdNT8vmEG2
	 v+HO5IBZ7clSy/97Y3p9lzSZci7059Odb07HtIaujQEWWPfagIqs4LN+e4gU0J6xIuakQ
	 N9mSIT9mFlBo2aXUFw1Avm1Jjbb73dbysp9CdlfeqzZ16IxGcFAH2U9g57tvUe2kQuQy7
	 uvKVt317WjworlhX4CWCjyObUOAP/lG6qF9+unh4ad9cblodW1CbRtUz8HHYIsmvvKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dn6pAt0j9W1lJCXgjcT72pBFnS3g6XoTM8DcdKeyC7E=;
	b=IaGfG6LcNfY0hpWjk0N1cqz73gVX6DVtajWl9CWw/29tZH++cgGtiKc7FCHHdzfYEN5l
	 BIGXbxXvU57/oten7PE3Q44UiF9zXlxpg7mZfP4A/DBSAD0bqEh7UM1eUFsl6NaKYYbS8
	 RcrVejuublpnLqPUV8p1GnAcL9N3toOrUkDwYpICZmK4nf13Af4CMm+uAER0MydipHzW/
	 mlIsS56DuNn4owzM/HpRdUyVfWULeunQmRT1eNIiuZbD49cTCyCh/kSaVfYCgvwu6j6Rq
	 ywMli4NGnN4zHHMfoVX9Gx06hf+uh3s27DZMuJdhDPd1GOyAOukYvDxUl5Zpd8iRYPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNGA6Ocj;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F11E606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F11E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNGA6Ocj
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b7839816d1so7954474c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535896; x=1799140696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dn6pAt0j9W1lJCXgjcT72pBFnS3g6XoTM8DcdKeyC7E=;
        b=PNGA6Ocj1re0NTuQGdJR5eYFU4FvDGK/WPPuBPAUsBK62kOYI2C2w2Cld9OlPrtvjz
         my0cRl3kJL0+XJ15xFL6MM3k94hh5flHrueQdbh9X16uTtPFXMLCXXZOaTBzHvx/8/wV
         GVfqDzIWCTd5O4dHF3Q0KbkIL4M5UfRsfssdlFTbdFpNbLDh2czGHuB4DWr6cwp8xG54
         G8E56ALeFE+s55arBJ7zmXly5bzVTw7vR2sVznWuYmml1HsAN5afqVYxm8qEh1oJbEuf
         aozVEb+ndASnbxJHLpMQd/FsqsscVvq/zIy4KsjIaoNgv82K26YPGjqVgykTmWHi7qNo
         vzvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535896; x=1799140696;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dn6pAt0j9W1lJCXgjcT72pBFnS3g6XoTM8DcdKeyC7E=;
        b=bAZBNIJusNfkzUcQFxyItvT+fqz+MpPzDqRfYKXNJ9aDs3xC6dDT2R1smm3qSFkqM5
         QAK9/r4XFme33hayj7kAcEhjyLA1VT9Lzm8HY2lphXuRyOMqvX5E5TtxcBiGBnTBN3p2
         aW5l4XluT6HCT1mVgOtVINDlP2XzBHBukKUOoY4O0PQXcUxzHZe05OMSAO8rbQ51yjI2
         OV/s1gen+7XibHlibeRtXokQPSlGAq975q/8gD+tam0BsPGHrrk8XfhRRlR4Zpo78TSf
         jVtK8hgtQR9dfFRwLdFhIlSaqAotD1KxvKg1wkxYJeGYxDB27OOkTnEjr09w+noVxaxO
         ooBg==
X-Forwarded-Encrypted: i=1; AL+hErG0fMmZ0rejQ4DKqjE4JMHtTyTGD0PngSEk64lw3y0FAF0YvMfcbB87hjGXaNrMvpbMYHyA/pZYj5kAbDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6XNPuqlFDVFggjXK5oSgh+8Vdlag4eXIV6gNu4shDuK04opQC
	RwZJ0Af3uiKoGMOeZhW17Rils7MJ4jb4JCGR3wYxZdJeXA6zr+cYX1oc
X-Gm-Gg: AZFdTZc0scwZb/QndRMZBm8tFPf1l0YKdgn9h4e/iZoUgp70XzOhUlx8oB9xoBrN+m7
	vFurzlMUCeRfFYZWB2XXkBo+cA7QLkHFwyLio0jywR7JsbOhfO1GHgvtO2dN7OJo7fZkg/Ge7Sg
	sFNGFh7qD0J6kQm5BgOLYxzU8bTfcOcTe4c76OAo9G+MXx6WFPBghvKGh4NufV+NJPr6bUB4TkM
	//xRSAOchJVTxcofG3WllE3OMrAOlQNqoejdK8D9YvxayZwZHYo1uUxzLYQTDCQzx10pa1iiAXV
	QbFSsOp8C48OvAHPVQIjp2apa8jAq6alJN3ms5n3ifjLbVjeDDDdh8LlzyeZlQt6kKToPnPebA5
	NxySGJFU1htTurhoTfXQ6EBRMZHtvUbXSnb2LJJYlBUJwR53VbI4A2iYjUkUMQZCSM7+yAT5iox
	VPevf8R6kJySvdmHdlnN6UoJ+StATL4wGgwPuu2djNE8itarkYHaVqw6j/SlUk90CGs9/q3q+ux
	4FRsYXrb+97+40P1VcWl5a9UpVAckPv2dAfocdxie952xxYHduUy9BxWRcd4MjXyxVlV1CfGFA3
	dGg8VhUoI7I0hJRHe93WZy/d+d7eTa32r1Lb7PIVER7xGUIxRVtmS1PvFDB44Zf9T0knUL9cCds
	/tLFS
X-Received: by 2002:a05:7022:b045:10b0:1c5:3da4:8891 with SMTP id a92af1059eb24-1c9b96cdee7mr23982646c88.27.1798535895535;
        Tue, 29 Dec 2026 01:18:15 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:15 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH 1/6] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Date: Tue, 29 Dec 2026 14:47:18 +0530
Message-ID: <20261229091725.345469-1-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add the dongwoon,dw9800w compatible string for the DW9800W VCM driver,
which shares the DW9719/DW9800K register layout and differs in its
default VCM switching frequency.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index 8e8d62436e0d..f8aea61784dc 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -10,10 +10,12 @@ maintainers:
   - André Apitzsch <git@apitzsch.eu>
 
 description:
-  The Dongwoon DW9718S/9719/9761 is a single 10-bit digital-to-analog converter
-  with 100 mA output current sink capability, designed for linear control of
-  voice coil motors (VCM) in camera lenses. This chip provides a Smart Actuator
-  Control (SAC) mode intended for driving voice coil lenses in camera modules.
+  The Dongwoon DW9718S/9719/9761/9800K/9800W is a single 10-bit digital-to-
+  analog converter with output current sink capability, designed for linear
+  control of voice coil motors (VCM) in camera lenses. These chips provide a
+  Smart Actuator Control (SAC) mode intended for driving voice coil lenses in
+  camera modules. The DW9800K/DW9800W are bi-direction VCM drivers that share
+  the DW9719 register layout and differ mainly in their default VCM frequency.
 
 properties:
   compatible:
@@ -22,6 +24,7 @@ properties:
       - dongwoon,dw9719
       - dongwoon,dw9761
       - dongwoon,dw9800k
+      - dongwoon,dw9800w
 
   reg:
     maxItems: 1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562086;
	b=4c6iyYP47GZcwBMwjL2LXq6ZRmPzbC5YhhoDQzejcWMltJOWk4eQbX+WPdlBmzhFzFxb
	 0nLKAK554b9q4OE7mxlg59WNtPeuFp8pNFUIcyLSzHuLJXnCoVW+2o9/ISjca0hTyCK2T
	 iIOp2N2eU6r3VaLasyLdPvj7PNP4meJ2zoQogJB4lGdJMTlPt9pGAZebk/CDEioPQJqVy
	 NGP6+7XNdCzjWuhkSzXT6TeaSisgeOP+nvTPie8I/DzaToqk70KIFcu/b35k8YPbD/Vgd
	 AbeCrdEdT9CklWTRtazhiteLUOHwlVsJHq66WAsyOS9MiNOb4ZPglPf2gypGWJdau/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZvrcrhdJr2NijpN5gr+dzZQcq8Ha9FL5ia/AoSoROLI=;
	b=AwcxhCfs0+H9BmB2apsITQhKt0xFRfq0KKSoPu5zXM+xxvx1zNZPX4nHB5iCesVaSabD
	 xHKkOZIhsDdtkJUhrBgDUF5BRRsqelarSKGUXehlmICMxU0UKm7y2zYBz0hmYK9thbRds
	 I+O/kf03rDbK2KR7xeErQb7CQad41tK7i+o2QN6ugImK+T2Eb0USt9Ud0ACT7dHi0c53M
	 tDqAlAMSsouKuRZGbwEEkGLuz8LCz2/uYhoQAHFMbHlQcvtR/Dc+I5cFulbSuTvDrXj+L
	 AqlhAVS7RnyNbkVPKzu2LsimFhs4S0OGn70OThSiezhtLlaWMxV19DJA4NTK3MQsFbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=I4Ln54n3;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51104606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51104606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=I4Ln54n3
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso4171817f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562085; x=1799166885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvrcrhdJr2NijpN5gr+dzZQcq8Ha9FL5ia/AoSoROLI=;
        b=I4Ln54n3zPgrg+GYlv3asaOg3aJa+DCYzIWdAmNn6XhLhnpgoXSxDnvtRvymo7Dq2D
         Oh7QG7R/U3DbGRN6qOWf5tZwyUtwxUoaaVtn+/CfnjW+HBC/sdSunQCOwE/Tz7KjSwhk
         H2gXAzeItoOnFhPCnMibForpE8TXQoVvXSYyI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562085; x=1799166885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZvrcrhdJr2NijpN5gr+dzZQcq8Ha9FL5ia/AoSoROLI=;
        b=mnSIiYrqfGRWclevbjHo8CF6qAvhXRw/X6+tkpcOljFM12fDsBFidrXfIHdgv81FAf
         NF3HgoUWI6M+JpTFAg4r+1GJbqvXSCKYTTzW76FfAdF2S0eFa4by5UODn6/71KssTdZM
         BB0T9IEjl3XIUKKb6GsYGp5k2dr0Lmc9uZH8KjXUDGXv3VDl3gniXEQ4/FrPXGaYoZ+K
         9Vz0U3oCWv6tlUBHnr4hUKUVT7Z+Jt6Diy9+JiFIQIwpCBSb03rZKK6hmMr1Xy7YMtgZ
         +2OIXYi0x46H0Qn8vgkT2UoCGLQT9Dn+ok9/6T83aSueU78yILm7Il2A5HrDjuNjTUvI
         CAqw==
X-Forwarded-Encrypted: i=1; AL+hErE9EOqj7bL6k5YLvCNKv+mV6tw+x0LZpmkYzsA8F/am3hJYv/t46pFzhflYRJuJ9fLwIsYIB++RMD7lmu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlgon9m3fCGNGVGTxL2fzf1uHEQSBTF2rI7ZpsgLOaBKTOfhMf
	Xj3mr8A1LqzRsv2T1qFobbXcf3LOsgsJ2JjQYDW/roPFDVX3Y8N0TsEaVYlRyLhEcKc=
X-Gm-Gg: AZFdTZdgfOvd9tQ6rYFlm6sHN1YGlRuGQh2dyclbxl8wFVEbhQzIIlDdUgYA5jqeXeV
	AHQdk+/iqnoma7BEel1pI1c8LftkozaNTsGiD9rSTIRRHBGsg0Z4odmtXinKpa0gJJ7HI9iMnes
	qjKWfCvC06xqPb6Vo0R9zUiSGrb71aWahtR8+gcGmHRH7qlOVOFLoOFI40JUxPdpF9/aRQWmcdZ
	IofGusdS0nLJ9ynXdfvE3SzN5C9eVIso1/ZvJSM1zVhXzAgo2xfoeDs7i88behqztFtPJ7AWC3k
	D6zivv6NNaCDGaAFTO9+NCdWgOXdyrAe0cZbvZTg03LoZ/F841F3IlTyXaw/y9zOpQlRFYSJ7P0
	6xGfTv7X3z/qGj0Sdcsr2dLJI+Fd+r2W4CxhKn08bWG8tS8Yp60EcO9M8qlTSYphzlwAyU//wik
	Kip1ItsI+2HA23nu7OR87EU9OONhCwtw0TgEOCnoDRvwzwy3npQqDrF3FLari7fFgOauI8VaPbE
	OeyoMhNnDcNw82/bW3d8dR+6KxsMaG0BbwpFGbiaFHq0okigSnEwCZYMFbPAb7loFF3qxYrrDJu
	4m9QV0tvlCaZySb/y08bAdxSXrdS2IoZdhgbOk9x7/OtY2gISJZoRPsvQMIDHNnjjduim74ZNzp
	YbprrC742kpQrltcIAPvGscvVaH+4lyyi8bAplPTZ/cBAjc+kj/UB75VtfYN16shGahptpbXLmT
	Jy1baOHqeBdhC6GtlOf/D6uMhbi/QA7wtlo8Zmq9GHm6IURO10hIWYxSnh7hyOCrDeng==
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id 5b1f17b1804b1-4bdcf8ed148mr373988975e9.34.1798562084720;
        Tue, 29 Dec 2026 08:34:44 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:44 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/6] drm/panel: simple: Support hw state readout
Date: Tue, 29 Dec 2026 17:34:12 +0100
Message-ID: <20261229163429.400131-6-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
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

Take over a panel left enabled by the bootloader without turning it
off. Take the runtime PM reference that prepare would have taken, so
that the supply of the panel stays on until it is unprepared.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/panel/panel-simple.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index 4455de340c34..368d8c30360b 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -406,11 +406,17 @@ static enum drm_panel_orientation panel_simple_get_orientation(struct drm_panel
 	return p->orientation;
 }
 
+static int panel_simple_atomic_sro_enable_resources(struct drm_panel *panel)
+{
+	return pm_runtime_resume_and_get(panel->dev);
+}
+
 static const struct drm_panel_funcs panel_simple_funcs = {
 	.disable = panel_simple_disable,
 	.unprepare = panel_simple_unprepare,
 	.prepare = panel_simple_prepare,
 	.enable = panel_simple_enable,
+	.atomic_sro_enable_resources = panel_simple_atomic_sro_enable_resources,
 	.get_modes = panel_simple_get_modes,
 	.get_orientation = panel_simple_get_orientation,
 };
-- 
2.43.0


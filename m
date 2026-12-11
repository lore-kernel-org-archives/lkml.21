Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997537;
	b=L3gXNUaCYB4OStJr+3plqmBdqbUdNRT2w3UEb32TYaEYr1t19loGP4jVBbFil4hpySQ3
	 bGcPgWSF8OfWRuBgFBNuTWAt6EQDOxZOwUo78PQ3ysekQowto04v0gIg94EUdqfZ8jfQ5
	 3UaiOuV1pC9hsdJjSI8BpaAOl+1D5rd1PnjBQzANNZTYZiGzA5pS7i6rNSL/cXNBjRRDc
	 u6F0r03ENLwyjIul6RMDJG3exPLrwHFnpE5RfbDloRiTB8/43bMTATRN3+HxFxBKmmXBv
	 /06Fc1AZ8wYnp//bS7L3q+IHTz8LKB+DMvh1wEzGY5QXOp2AahpxkAK+9hMj1OIQCIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
	b=OrN37Qt6WDKY0Rf9qfeCtLD+NEGUb17drjUwD1bmsl2aNOUadJwo8iutf1kp0kf7lNyX
	 1MR6Aa4ddpoxlXw55E3lHEGlkNi3rthSK9MIDiQ1/cvqxW4Qe5Oqh/yilvSmSTBEqXtQb
	 20UXZIqOoWNZ72jnJxONlxHW49HQ8zDZr1dMYr9iYiBD92/e9UXZxuR33OVi4l494rSiS
	 3PdIWYPVxhUYKGObaPXvILxRJTOQrduCSSr1dX9HiEzviwzdRWqDR3B+BZdAfsFXspqWp
	 h8b1MlzbWctzOmgK8W+g1R6KK6aWSRA4fsTf89GKD6Rl219LjPan83Gmm9Zsd5p7naQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNlgnwPw;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A16606A688
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A16606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNlgnwPw
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso6875495e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997536; x=1797602336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
        b=YNlgnwPw0ZFPdss98ez8jtXuDHSLcWLmXk1MYWg0BoH3iKwX+MQw1GTORMwstx/0Kb
         Z05xbLV3fnFNKPRsTOqnyqClqV5eHkUxRplgPBXnBN4IDTGLERI7zSjmI3uQDmDDY5i1
         LehbVOL8iKMedix4F0CMEBI7tgzJqW5lESrji/jKTb5ZTt2AirHw80s9IH5eEDiGqmxX
         NTuWcHQE2SdQjF3XTrVCmncNwFKNGYimcSr/irl3g1d3pR2HH24TBwP08yHd+jn7KvAs
         8ENifbj57lZVRw/cnSAyrhSJ6pZtAMRyp7wyw3qelFLxakvBhBGzDhrV+W3vfIGcxzec
         1Uzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997536; x=1797602336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EMqN+IFNYURMesNr+LjjzQIs+Cme0Z0anVgZfx0xMWc=;
        b=A84gkQqqE+goJ+Jlibrv7nzQsUHbjveDQahGXPshzGNXHXnijJlYI82FWdVJTtW7ky
         TQoJyIkqOVfT9K7v5wPRUVVKO9S5vtXdJdig9BxPhFSsuSetvy9Evn9ZTD7YSpJSJGwe
         DgurO9YLEV7sG/jpnt3exPTKx2n2uYpmOb63BPdOlQ6W6PgrkKUh6KVxh77MovPmRu5n
         pedBUgMs6MZeaEQwL2QxC/BK+FCbNN6ev1KHASHNrTeQ9Ad1EfsCdjTmnXHAZgreg6uI
         87EfbTNHco5IAndxMBSwr8Di8kntWht/bSEoW6aC7zWKkY8FWbc0d77bjp7lYGSZNE+L
         AV3w==
X-Forwarded-Encrypted: i=1; AL+hErHbcd68riYZqdntnGpi4oG9DF9Tdbe8ohmyrwgbPrq7Z0BY8ITiMEreDo+BTdOgEy2c9PhDH5YT6NGgL3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XWtwLRNOjMa+QVkaKTClq7jvTidKFo8ye5nrg0dF/2uKlMO54
	oEg3Frq+PMpI+W/qyNmKmzJE6bbCSGB8P0NEGcL3gUqyy4D/XdUW8ClJ
X-Gm-Gg: AZFdTZcyq1g55MX0NZGTzzZ5AhrcRaAJpTXm/IIKO2PdZloHrv5exliNQ64jzJ7OmEg
	UgAdzu+TiRtssE71aZDN8i2T+PAkPlp3FfLZxDXbLNh4dJ16Pvy91nTefob7PWKI3TUqHLmWOIU
	3sk0JJagxiJhBBZ6B8nLyZJtgLbO42AlKhUNfNkxK4ImcAw+TEb6CEFFwZtSflWdVk32xOsf0m/
	L6w0YCoXykw3TzQ5L7rqGRI4KQ69AWP55Nb6/ItRw4+NdOXwuACdRD5OtCv/fYZkrutGPvk90/K
	dtsl5b+ZjkdiEVYOKOnJPGyP6LnEcI1ulVXpj70zIPtYKl2tbdNg6AX8C2HqMWRqLjlrvf1TrIJ
	zW5HwKeGh7IF/JCZ0dkAApdkqScDHY7+dHUhAEVp/1Om3f4RysApksK7Dh+8iXRAKUyhmyD70OP
	AVoo6O96Pnn/6dydFej67H/DSckzCNFNXKzmZQGzXt+nHWxXlYOEDlsG/+CuytPV+Qmr2uT45ol
	j0NKKmj6INb3mvoYPFY4K2RPOxHORVhu+rmTk62lY/upZnPryHAhUP4hLstX/PLDake4oT+87hf
	dLhHEKZJv7cgMU+nlxxw/aUKppUdFCXgzehcm/qLrkBxFkcJgco=
X-Received: by 2002:a05:600c:6215:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bc27b66898mr59300755e9.18.1796997535419;
        Fri, 11 Dec 2026 05:58:55 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:55 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 8/9] ARM: dts: sigmastar: v7: Add sizes and ranges to sram
Date: Fri, 11 Dec 2026 14:58:36 +0100
Message-ID: <20261211135837.1216279-9-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

Add some missing properties to the SRAM node to make the dt
validation happy.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
index db661e189eec4..e50e4000d1eec 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
@@ -187,6 +187,9 @@ pm_uart: serial@221000 {
 		imi: sram@a0000000 {
 			compatible = "mmio-sram";
 			reg = <0xa0000000 0x10000>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			ranges = <0 0xa0000000 0x10000>;
 		};
 	};
 };
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952259;
	b=bV/E+RcDghA8eqE/EOXjjBNcfGCN7/jA0WnIoLXLGlDCaHaK1hPHnwTtJpdfpFup1P0A
	 7eU53ajcqoicpzWSOkY5bbIIFJ7KaKt4R5BJjBgMNOP1PRMscN5LNNkN8B0aDEuZIJAsk
	 fCHLb3sirOyckoqiMXKf/yKwDzOFsHVfnYpVJsa7sqhbmHL5o4x6v+riUzNgMnmCFsAqY
	 fydzYTFcdf1jrFTOn2H1A6B33LJgG3wtwBFSCZHrdPESpcFYTYHdy60DNkx47hBP3atDU
	 Kwb5FL9Wm8mPFg1Zf5Nk57s4Bkl/koTtJ6fEPcWtOXFFVBvn1/vNAkEM53gPeJRtDbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
	b=Mb3yYYTJbpFb4Pe/ZrMa4SrZZx5TF2CGOupAJltz45cB3M3QNM3LfLUDEv0d6l4cDDAh
	 4fe+E8MwgbmZIiFoo3udFRrGeE2+1RaoyJDUa/6iKqFEdwecLxFY1q63ndzljHTG+X6uh
	 YqoGbOv/A2bGpcWw0LXYlHCfnArE6G62iFxLs6Gnux9c/MQcZdZoHhiSX0HXyuU8i/TcL
	 iuV+kh5kBxr4qV1ngRpLoD3UUyZow8Y/9ctFLE5a38CbpYF+yUkXBfZqmgvSjIHUWfTvn
	 Kt0mBUaDkUxgS1/5MeP90UtV5GO7MoOG2wbtSWt16zkvYJkllFUdKc1WHkMHbb3pOeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFE4606A6A3
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BFE4606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e09aa5264so5549627f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952256; x=1796557056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=oFeDmLI8mznGXOQH/gGfc8VVEZhuo0GTsiYBcU0ONxSw+dqmJm4+7LarCaQvE4frnj
         ZFunqRY+n2Dcd0JruWzxtRfLt43EBHcRGt5eBddkcchDFghNbqXHIhUqq16GdXjvlJuN
         elRYtTQwii2HbUhrHp8/WBuEhlMQ+CObJjotFoY5JjRq3fqj479rt3AmZ6fbNeDzlgqQ
         1oEcyjW15fX7HTrKWOlf4ivC5AjbAg6wXOtBJqdI1gaYXlW/Oir3N59LoStf1wOvqC1x
         qTP+4PrPD3nq5nHikqrgh+PXxMm7h0gohneL5nKFubSiyJ8W9L92a4pZKp2nFxLR2RjI
         pD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952256; x=1796557056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=un0I3cKrQRBgw5ikDeImDC772sA7tjrwasv6iKL/9r5N/FGLJXdIn5IT/Bqryfb64s
         6J0K7UJCMTfzhBLLfjZ9XEqt8nAIHegJMNN0HN35FdS0hnrQkHEG+RG5IUY4qrcbAeM+
         Tu4vUsOhVJt4cjxk//yWI3v3J/ytNYKGVZuIJuEmifxxAHuBCQTeCTp2gRnMnaqZeSjh
         c4bIn/11N6+ZgFJ6kxu94yDC27s0sVprhfPfr5wzDl6sIhr2qj3CTDfaChmYSIo4vAyk
         T/qzrxfIWQm/wrS8UcGzknsjiBxYpXM9Vx1UxkEd55PhfBHV6nWWdzjMhiKSvvxXgqVB
         5xRg==
X-Forwarded-Encrypted: i=1; AL+hErFW5wrkTW0J/YSfKszXRPt/RrOqWOuYzaDxBSzhIxqacdEGhFjSPOWYIX1hvsPHPQGceDYS+/bd69HzSX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kxME7bHXizhwsCVabfl/SUyfPi8Qikpwrb/ymhpw969HvbwxT
	LWI0u1t8f1YIDuVoV3727MEFpQ8fOzgwpx/4SQZwJk5TswFWVaHd6eX6VsnAyi7egow=
X-Gm-Gg: AZFdTZc9K/n8pClcet/406lfbXd/SXqgZcXYHBjkULBbmz9BxxkjZYUGes4AcIoX/x2
	dvdhoturLfGORB50swFHKUeQ6pxe5EsjCwPpw84kIyCBO30eb3rE/bpVeQX8VqSxm1xlrj27XQg
	91GlN2y6ZTfW1EfvssGdr70X45pBYOnPI8KnNUOD9HVgIL8HkNJdHCmuqjxE/dJE9D8TXg31kDm
	YJtbmEMpede8k3xukChAW2pxy0ACLP/bEwjkXS5T/blIlM0cv2RjjDJlDuoBrjLL+tftlBNW5aC
	TWiYBrJfFXZ7K3D1hogh9x13U/63rG8juQhnY1cOeGKiddQwXRN47uDLqLgTA/TD/jClrywWZ9y
	K5ElQYjqIWRjLd/aE6cfo8zs7JOjE8K0jtZX55q+8NyTA8DTlrrC5dW4RefzwHC6C0jKIZ2QTTq
	fhKJJ9GxnLvbsobT/Hp8UUqaUvfuudsCNi1QooeChXO0rjqgqK1kccxhEO+ZHf7Ev9PyT+gdn2D
	PS3spLOc4ZvJn4SjyKdxbxFlfa/1jg7C9+Bn3bLHtnxKjQuKm+mBx3f0brW4Apuyb/fwr+6X+zd
	+SidnBP8b/YdmczdNfkhTUJ233D4oBuyHw7HOelPF+PH+CpTgBlWp9WV5KMh2FFc229X7z20tfB
	j5YqtVQB31QUXO3amaOAKLldQ6OrMxnlUCtDE6E+GCr5MUdfLrA==
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr58068157f8f.4.1795952256014;
        Sun, 29 Nov 2026 03:37:36 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:34 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:47 +0100
Subject: [PATCH v4 14/14] arm64: dts: ti: k3-j722s: Add second submailbox
 to the C7x cores
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-14-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

For firmware that uses something other than RPMsg for communication with
the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
index a59c3648d805..611220ff2655 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
@@ -86,6 +86,11 @@ mbox_c7x_0: mbox-c7x-0 {
 		ti,mbox-rx = <0 0 0>;
 		ti,mbox-tx = <1 0 0>;
 	};
+
+	mbox_c7x_0_client: mbox-c7x-0-client {
+		ti,mbox-rx = <3 0 0>;
+		ti,mbox-tx = <2 0 0>;
+	};
 };
 
 &mailbox0_cluster3 {
@@ -100,6 +105,11 @@ mbox_c7x_1: mbox-c7x-1 {
 		ti,mbox-rx = <2 0 0>;
 		ti,mbox-tx = <3 0 0>;
 	};
+
+	mbox_c7x_1_client: mbox-c7x-1-client {
+		ti,mbox-rx = <5 0 0>;
+		ti,mbox-tx = <4 0 0>;
+	};
 };
 
 /* Timers are used by Remoteproc firmware */
@@ -152,14 +162,16 @@ &main_r5fss0_core0 {
 };
 
 &c7x_0 {
-	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>;
+	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>,
+		 <&mailbox0_cluster2 &mbox_c7x_0_client>;
 	memory-region = <&c7x_0_dma_memory_region>,
 			<&c7x_0_memory_region>;
 	status = "okay";
 };
 
 &c7x_1 {
-	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>;
+	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>,
+		 <&mailbox0_cluster3 &mbox_c7x_1_client>;
 	memory-region = <&c7x_1_dma_memory_region>,
 			<&c7x_1_memory_region>;
 	status = "okay";

-- 
2.54.0


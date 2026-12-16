Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379426;
	b=G8yZAs6XK9Q06i+4OAH4r3OZyFpRkMhKC9h9RLyrvq856VCE0/K83H6d6VX9A29AGo5g
	 Tn/oI1/mjeelLM2smiNvM4kqVSNmInQOkZNok7OSWB0zxA3wqu8DShTnQEDUKG1FJB3ny
	 lEWnb/oyrCio1zC029oUUjgef7otFtQgzaPU921TEWDUio8zAvSGHaC2FgIjHi36nEE7P
	 T/zokPEAC9cnY2i590UVjADvXK+G4fSSreKsvP0Li0n8GkXKpZF90i+tgz/Hn+xiQWT+T
	 yyiakYKOwYXl3Bl9b8kp0ofh3TjhMNfYfJsM8MOmcqY70DwU+/YunVNmekPSk+2O0bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
	b=rj3ut5cAuf/8yUTAPh0Ca4rpeJVgjZznYjevk6m8W6i7xjwof8aRlfKVKJwjBoEtYTa1
	 +qMxqXkqJubSlMTg6QW90ZnpzzsIRYjuBLY3BWkvDOzgmxokcY8NIkcMRRvpoWrXL3vWr
	 ZgnhbJSdOtaq5Wzdxoa1lUaI9Gh7nXuWmSYcHot8C9xAqfaACLzlWb31WIrSvuxjdROzX
	 QYYwbnXG4tEQQTlJr7CLhkQkheBcEm/2a8O7mRULgHbyvgBcLzM1hZ3291fKSWcuvSqob
	 /vyAEH6CnoIPkfu0JeK3EVICjtQfDw/dAuDDkmOVAkcmi3GGlpe4TlMTImdv+F0Xb2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWp8Ll9n;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F944606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F944606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWp8Ll9n
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-864b9327831so766244a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379424; x=1797984224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=PWp8Ll9n4Ny0VJwb4nLUSIc4OLXDbZN90TxwCYO5hfdLP+3WWZF39PZxcnvct9Nlsa
         rkV6cuvEkveFrxE+hdA8P6kgpxD2u2q38YikCeFCkESVVm2bvnCUuyGWf1hyhzn81CJb
         uqNQ+qFFJuU6ie1hoO4iP+4YuC+KWTuKyl8vspN6EDDjcRlp3zWKmBpzLIqFztKpsJrV
         ZH/B44hxB2WYjICAsKWtrgwLiL8ej+YDQA0MFoyZ/Q0DUnisTmiHHT0cEXA7vdYKgfkd
         uZ53SiPJ91FKvwC4QUgy/QFhLwVyZw6YqBRmt4RSKWLPfvnXB96ncN007vuOMzBgSBfd
         UZnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379424; x=1797984224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=yqRWFVY246ywYf2HSXUOLEeELeMC10EyXTr1zXianmuqjgUUp0V4noyCeRQSC4aFB3
         3JWzmYwyPU/HxGw1zFiAkozbgHvVbID9R5BMvvVKjpw/caOdd+E/kR2BRUTFCEp0k4Oj
         1OyEa6xrFN29eT0i3ojlqtOjo9qTX6KpP0EvBg6EpT/VSJfpXPDtfELD6GyIEHvdObep
         XFTDDMtDaNtsHs+0Yp4RUdIlA4aeUOXFZ+DHwuPCHNaRwAETXcnc9AUb26VQDKaEVxcU
         RlC0PBmaXzIwI7FG1IvcfyBWU+SJ03PGQv62pp7rFKDjnahpYKvnYknePf+zSntowHaw
         4n2w==
X-Forwarded-Encrypted: i=1; AL+hErExoXpcdqdsmrZI6x0+O2cRmrP1/3uHojSlJXOqM3i4el3a1Ot2QT2KgSCbyPJJqP1cuemAXfFsfu7g/oE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJCLWfh73UcDucFUeUX3AibeDhFjoT7/m1qOFBFPKkw3oejBql
	4YADsucrR33146dXJ5iQdTXhFe8LzwiK4GCtIAWom9kKMQpptpp03rv6
X-Gm-Gg: AZFdTZdm8NYWT2ssdfTyYRgKJoNOIcd2nEOj1RXH97VqzWASZMngy6WVh7ljO2EOzmR
	5sSTItoGW044VP3Pjn8cDGwJYjpBCwe0qyzgxmEkxSe8RgiLft960SaEcktoQ6CtJaqzBvWtpDt
	7hyS5XdlyStaN/8z9riT/e+pEkhdXf5BcrnR6G+ixolr96+tuQYqqXqYKXfkXfKCX0W+VfVn3qW
	R70rj0mdUCfVAsOTV+g4Wx5ucFsGbbLP5gQ00OZ/2rZ9wIhO6fW/GDAQRq0mSk8N+jKYN4KIiQX
	rMP8cKhKcES5dPzd8kZdbEMtinpckl7shPLWgdDaZ4bH8Rmm7M+/aeOg1gU11qVv0pJfTJZiBfW
	gq1z2tybpgKGDgojfMdoYCFZH9wv68kZCwJ3clZGWZ6yJssk8YTCtKRGD8QQVRLUMLPLA0mMdrj
	ITdrRKaHZbdCAunqkPt1UgMqKsrayUFB6O0BXUjOFzvA9Z1jLYdor/R+rZDzal/3gKtXHzRNrmP
	z+kOQCfEks73YZvwkXHGhv9jeVu1rXEVBD1agY+t/0ZuAXRcJtr8Fj8CpiKig4KsK2XUtBFAHYG
	KPS74k3EAiTF7t2HJcPDC7kcTlsVoRmxSQYZTR30FACe8I2aWFnPOKQXXyW5TZZWKUKAq5FrqBL
	vRKZZl2CgvIVPLU3WhRHvSSJGbsP6L96GySQqMIvE3ymJ/DUtZPZpJGhZl5/RPtpB/DX/vfBQLy
	I3BOlSidyHgdwHBrhrjwNCzfqDgZA/dWRuOJoDW0kMWsLQpUM6RzwVO2Tda9OG8ypmjiPy0vLy+
	JI=
X-Received: by 2002:a05:6830:411a:b0:862:9deb:85c1 with SMTP id 46e09a7af769-8661cc5097dmr303192a34.14.1797379424286;
        Tue, 15 Dec 2026 16:03:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:10 -0700
Subject: [PATCH v5 11/16] dmaengine: virt-dma: share the DMAengine
 synchronization callback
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-11-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.li@oss.nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev

Several virt-dma drivers implement device_synchronize with a wrapper that
only converts the DMA channel and calls vchan_synchronize(). Provide
vchan_dma_synchronize() with the DMAengine callback signature so these
drivers can assign it directly.

Use it in the next patch to wait for sun6i callbacks after stopping the
channel and preventing further completions.

Suggested-by: Frank Li <Frank.li@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com> # hsu, idma64, virt-dma
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com> # stm32, virt-dma
Reviewed-by: Keguang Zhang <keguang.zhang@gmail.com> # loongson1, virt-dma
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6329c58f285a 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -250,4 +250,19 @@ static inline void vchan_synchronize(struct virt_dma_chan *vc)
 	vchan_dma_desc_free_list(vc, &head);
 }
 
+/**
+ * vchan_dma_synchronize - DMAengine callback to synchronize a virtual channel
+ * @chan: DMA channel to synchronize
+ *
+ * Use as device_synchronize when device_terminate_all has stopped the channel
+ * and prevented new callbacks from being scheduled. This waits for callbacks
+ * and frees terminated descriptors through vchan_synchronize().
+ *
+ * Context: non-atomic context, with no locks held that callbacks need.
+ */
+static inline void vchan_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(to_virt_chan(chan));
+}
+
 #endif

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839348;
	b=tQvCCBMTXTKLCoWmSs+a9N9SBhs+83Ngoba+if9yuaVFMr/RhKyKPGpw9iHrWVZ750vk
	 1o9MZ2lHC2B5d17UuHYdY+TE1XluVQM1uKQQ84r4Ii1ucDW/RhxyAAITLgSls4muZsM7V
	 ZLva4Oyg4GpquGAsGxcTURFh7+zWmj47UMyzRX+Aom6GyJ5/ek9+E6V/4llwDfquSSUvi
	 DFITylbfHrCfQ6+a+Jm/kArxCPn6/0lMmcfYRToIHXK5MngmUvFEmQcIeznNUteORYQmL
	 JD7/Jq+K65XV1/CLEO3KJxtX8+BH1TMydTvlJhnT0GF1QDZrtpH4H1e6HzJ17NRPrVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=jIsbYL3W2unmxVDmpBh2R9OAJcT3oeEzfx7EL2DrC40=;
	b=O2rwXx3E4c1iIIEdFjOt70VEIkLGzhs9usfNvz18sebHVxkJWjio9er/OtIHIeQ0PYCn
	 o9WiNOJNwt0NxFH4aoYEWr8kgwa9M/mWQ/f7lEIjtu6Kee2ibDiyX9lSs6LmNrzw35xtE
	 Mvif3CONcE8a0+SLCDXa6vNIWSj/ZYdWD/UeRk5GUO4N8retRqBM5d56sg3u4i3dDomtD
	 Y2Fz9ArQkU+Wq1BGmk9mT/wwkVsv+DIToI1HhhrtdzODS6pvcvUrPbiQTkUbE9OB22nyP
	 R21oiIBcVZjOu7G/MkbMkKnLgr2wAcqE/VfqCr1IVz0DfLUgdznErCgJRLrdnZREKsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfmLT3iH;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C28606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C28606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfmLT3iH
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2500636a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839348; x=1798444148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIsbYL3W2unmxVDmpBh2R9OAJcT3oeEzfx7EL2DrC40=;
        b=nfmLT3iHehNm1PgCZ5UzWlCEiFoMn+whoMGRm66g08BTWb8YThT3My/Jv+hNNFPHgk
         0avpCE5qfTBUPx/8OCPYGIaBp5J9/6JN1CJfeSvdEtQP9D3zem+LNy0z9S0TZK8Qo7Ru
         HJK8gq3Mmd1x5Ysr/DtBo8p8UzW/sUJ2LkWTYC7uoAJGx9u/QhfEzD9j1eMxVKqIGlP1
         Iq2O62+6gFf/R3thNrbuhxoq8t8airsw9AuHYf7B0WdOTvMjTYmNWsJtl4r3bHRAzyh/
         uVJzs+Z3UlSV2cxtMR+ZTBbqScTd1LxSg+rJ/+OouC3olX4w4/HYtbJxEpuQcRReAv7z
         CUaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839348; x=1798444148;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIsbYL3W2unmxVDmpBh2R9OAJcT3oeEzfx7EL2DrC40=;
        b=oSbpZj4gIiEH1lia1FftT6EJutwFof+HViUpGBXmG9gKjlH0KOhktUDQo/1wmQoP6Z
         6zIm1LlRm94W59fh64aAga1mws1l5qcHhOl2kmh8MW86xWkMEJ2AF8uaP6bTLF9npOxb
         yzfH1K6JMSrq4D5bFdmaCu27/1U7RoMDnwN5sf/6CgvdEcNmGk4ihaZ9Q6Pif4ydzbQP
         AIDY57mSf7/+Kv9aU5rWheKiSdpfR4mHPA1yTI8mC7dq+hKVrzXmiYrlABK6jrsZ9cn4
         hJnBRwWUNUaafCJI5f9e/etg7zfAI4bn4nMsV8iYMEzxuTpqVxPDK1PhXCU1PB3cts1x
         GvVw==
X-Forwarded-Encrypted: i=1; AL+hErGEafJ0z424ehz0nnL+25rOZ2zukYU51vtf3tPv3bVonARTO58FKLfdf7XkmvIjhQfqo52Hpa1P8Q8hYzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCg9XR3l7flcXhOI6lXe0tkpO9jcQxQhEN+7WJGQ5gwfhFDHc6
	KMVeulCKMO14u63V0jDKPvmTUHvrWWvsb0SZr24pmroa7T5sQgJZwrfb
X-Gm-Gg: AZFdTZfFP+VkDTQupReJFwCetDmj5t4cD1kvVEUngt7hKkZ+kmEq58hSwN+yJ/oQ3v3
	kTOe213GIqvlj3NShiW/BmoGw/F4SRFvbZVVqgAzryBcsmhiFSSuYNPFkUJO6wzbCq8LA8+23zA
	FxQ9c47w9lEVGlKHc4soc9IZpdDbU9U8SseiKJlxUQFlq0LUjOzJ7kJy7OrzkX5tdw1BQdi8zV7
	StKdKUnMj0jlxH0AxruOdYnvHFLdx/792YfChCRyjMzvoniqIV+4L7HwQ2mOOTTU3hKH0TDQEru
	nF1ge+sR4hStUYwaIa5mJgbsVYp5STREh4FUpmRkbXFrVQdwuWGVxrKz8ZjKx1tadXYYanQElFD
	fz5NUH38GgV2DJCgpLPOWx6/tJMzDtGILSA10GkqWl4Xuleq7n7DLzKAZvITqDGXnMha9m1mGpa
	0C3U5z3ehUSXQ/un5nCua/KUQW2zxHyr9mrLVI1tc5vxCeQ74RiedGX9g8HRz31ZrPMkdl/FDog
	yFDTNZa5oUcyxtOZTaYkMujuyKI41F2zlYl6mH76F6nNI0u8ZKyUFKOwPYX+8EqIk4zz6Kwhgpk
	JClkSnANfJjcGxh7T+i7WFS+3wGsvA0Akmg7Cl2AgxXGo69/2c+Xx45VAjHwxNJ9m8Yu5FyT6HI
	bdcpUgQKGQsdNi3tDoaAcu+lnJFRgyw9Txy8UTCQ9+/i72lU=
X-Received: by 2002:a17:90b:1d51:b0:3b9:3017:2b56 with SMTP id 98e67ed59e1d1-3b9b69225e1mr4842736a91.46.1797839347597;
        Sun, 20 Dec 2026 23:49:07 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm4834615b3a.44.2026.12.20.23.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:49:07 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Zhi Wang <zhiw@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Carlos Llamas <cmllamas@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v4 1/2] block: move BLK_DEV_MAX_SECTORS to blkdev.h
Date: Mon, 21 Dec 2026 15:47:56 +0800
Message-ID: <20261219-rnull-overflow-v4-v4-1-da6a7fdf7897@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
References: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

BLK_DEV_MAX_SECTORS is defined in the private block/blk.h header. The Rust
block abstraction needs this device-capacity limit through its generated
bindings so rnull can reject sizes that set_capacity() would clamp.

Move the existing definition to include/linux/blkdev.h, making the macro
available to users of the public block-device header. Its value and all
existing C uses remain unchanged.

Link: https://lore.kernel.org/all/179758821666.3884985.13618926476705991402.b4-review@b4/
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 block/blk.h            | 1 -
 include/linux/blkdev.h | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/block/blk.h b/block/blk.h
index 105fff157bfb..13fa24aa05ea 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -23,7 +23,6 @@ struct elv_change_ctx;
  */
 #define BLK_DEF_MAX_SECTORS_CAP	(SZ_4M >> SECTOR_SHIFT)
 
-#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
 #define	BLK_MIN_SEGMENT_SIZE	4096
 
 /* Max future timer expiry for timeouts */
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..3acdcb895394 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -58,6 +58,8 @@ extern const struct class block_class;
 #define DISK_MAX_PARTS			256
 #define DISK_NAME_LEN			32
 
+#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
+
 #define PARTITION_META_INFO_VOLNAMELTH	64
 /*
  * Enough for the string representation of any kind of UUID plus NULL.

-- 
2.43.0


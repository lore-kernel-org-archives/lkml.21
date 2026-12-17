Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474045;
	b=E5pU+Av59sSBUN7DAkPWPlRFS0gOSbwwHiRZj88vKz/RU/ONDQuBwoTNM81oLdI3w3xJ
	 4r7+5BC/tDKDpDJ4ICygPu0lhCYKKR/h+2+GW0gSQH53Sfa7fplM5p4/gl+82H8t6skLV
	 lT5ia72Zw67Su5CBrs1c36wTuaeaHMWEh0CEdNCnks5MjC0xlQkm2j0CdegNFWQwCCJjk
	 r7P/oA/6n5PMSGrnFFi9DOYIyciI7yzZyadUdBUcJ11LtSQNRzthJaLx8Pyjq+wmsZ8AX
	 OCGd+SqAzlVeNueIEURbIqNIg/28bBMoIVC41CnZYOAQvUI/XlggNMdZYMxU36YTdEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=9qrw0eLem/kHYAfrUyPI1/3Y9tP2zdpZCLEUgx1Cp6k=;
	b=I1AQ504Ey6cqucjiNSvK3UrSW2HGGm0r7hd25OLIkv3upiOzL2wK1XuvkzonRJ6m8pmG
	 KgrT0KkRhhi6WJXSHu2CcQAhT7Z01U+Ilb16DFTaIs8+goPBIt2UZIHdSlEGnRYrkkrHE
	 kxym67IFYOQfd6NvK1+gDw/PGFD8ibRVcd2PGnJ40NbqgxYFFEVwK7QuUgmbQvJ1l9xrq
	 7isFzQYo9OxIApLWcsQ8Sk9iAqSrdWE5+REPRNQk4HC6l3lhP2Ip6u3ay1rA1zjZTZm+Q
	 LGYYxlyE+Gat+FgOcAL6m9h/cWX1cO6KK/YZcGS0E2zZxSgK4FMsXH/2sNQJsr5AJ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bh6hd21d;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB360606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB360606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bh6hd21d
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so110996a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474044; x=1798078844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9qrw0eLem/kHYAfrUyPI1/3Y9tP2zdpZCLEUgx1Cp6k=;
        b=bh6hd21d/ZagK/qXB91ONI4HOz6vsMuBte+eU8YvBfQT5dmh+WoaRLbf/iw0C9yuvS
         FuoPx9AfHV3KK6HCBn4XNjqEnfhT6F6mZelnporW6t2K/DBuTqb4LT6r3dWRa1wFooOI
         XUZK7vJvPDCbGkp/lJ3LIHusGLBGkKRWQtjpyjctXkPGbs1I0E54DvOAfA1fWAfk4Nat
         wcDYs4BVtOdS28R9cg8avLtbFzt9CHCbPnYBTG+V4dOtgd2MOhpThuS6AT4fiSUGaIu4
         KDTf+TVw+c5y9B99aUQaXStbpfPqcY5vV5elmCUS1rz0xr30Lg6Nx1j6KTOTDip7MiTg
         kc7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474044; x=1798078844;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9qrw0eLem/kHYAfrUyPI1/3Y9tP2zdpZCLEUgx1Cp6k=;
        b=BU2IE7x/GquTwpoM3t31h/UIseGUPMzgjGClIDjgeoQiMfczCTlSlQrg/05hSvWbHu
         fXXpvqL6z63yZ2aHJmOLTuPfCFOETMsANInqTWE0P92WOdnZx3KU8N2xN8tWl0o8FFVW
         e5msL1QFZ8XT7EJU70qCX9jFyCcEPnb/LV66BvlsaslB6BeBooojoOYO5dFFZa8z+2JF
         qP4xVqDmJdm+BF3B9/SdCsYICntA8fry9M4L3tRdmrRIbesfTmXZjg17ktlGtXu90fvY
         dPuvgDr+6m8E54dAAysDN5zywUyMdqHN4AOsmZ0FLsUwyeU5/q2C7bMuN6eHP+phn34W
         2eRA==
X-Forwarded-Encrypted: i=1; AL+hErF+jDTLnatRrh+64I/56gOPjQgD0JhwxGsjaZJCnCKIcWNhQRq0VOwZJcHKHNMGDLkC6tnri36+DPl+MyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjL8cey2ACchSTASFPf1qpSUSz0vFm6OI7FkWkY78kjXAP0b8d
	MMemFQr5eSl7cuu2fvy4C9QmuzDoWv8i99xhvP109To9tnYYL9evVekd
X-Gm-Gg: AZFdTZeHfl3AKXGCw3MLcxebqOLQoT7Nl/FgKbNoFSMagGvpvIQK9HNT72g8DMvD9ez
	JQMJ3g28xZlp3wF5yGx0JSsKb/jNktzN1ERQ8QoaBE7CuUD1w/Xj5BxftB3gekDm496sG2FNtEr
	xidNz/iHsj6Zmhg9/0unVJvZzN/ktgsWMN3JmssVwHNX+45IsU3oFmISrn82J8TO1YBFgFlvYkF
	qDeIiMQneZ1IwrZ1Oh9T9rbvYhjOEZ+BoLnp6qurI/+hL5pxPqxDsXoyc8WB3yziH/Mrpm2qjG6
	DU0rFLDifgAs3/aIuxKOXuAhyIsIhf3e6sKzdQTIkQ98nHQhX4wIAP1oWp13JeSKOKWCtoXkUJF
	68A78u+/R+a8kjR1PcIq2c5S9Ubf5P4lBaDrDS7oNuCgvL4kEuTI2zhFOdX+erMk7L7K/VxLuE9
	yDMxLp6ZEpqlSJh1hUOPGpAyOUXJTYru5cqNBPj+B12Ej65dw/yi9zY3/sIy+/GPOWA/hor5Vaf
	84j06gqxR36Cnc8oQg9lZb+CLjrQAao62aeXE8kRqy4ZPM7ixP77rJdqSn7kBGM8lsRGtxb9kPM
	2UhuHxWI1phvgyiWxADvTSh7yBZ1NjSUblhaMQ4QLMu7uCPhLYj9G07mVohjNbJ//K/KTATFLO9
	47QOyV3Byqao/2ADjQa5dQHC361tpCtoz2B92zUb0hxY8HWk=
X-Received: by 2002:a05:6a21:8a92:b0:3eb:37a7:12a2 with SMTP id adf61e73a8af0-429e84b1748mr505589637.33.1797474043953;
        Wed, 16 Dec 2026 18:20:43 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:20:43 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and error codes
Date: Thu, 17 Dec 2026 10:20:12 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261212-binder-batch3-2-functional-v1-20261212-85b8130c7a78
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

These four commits align userspace-visible identifiers and error codes
with the existing Binder interfaces and corresponding C implementation.

Patch 1 makes binderfs report the BINDERFS_SUPER_MAGIC UAPI value.
Patch 2 maps copy failures in three ioctls to EINVAL, retaining later
validation errors from set_as_manager().
Patch 3 reports an invalid transaction-size sum as EINVAL before any
allocation is attempted.
Patch 4 reports transaction-stack protocol violations as EPROTO,
which is visible through BINDER_GET_EXTENDED_ERROR.

This series applies directly to v7.4-rc5.

The exported patch emails pass git am --whitespace=error on a clean
base. The same code changes were previously build-tested on x86_64
with LLVM=1 and CLIPPY=1 for rust/kernel.o and the Binder directory.

Link: https://lore.kernel.org/all/2026121152-glamour-hunger-82ae@gregkh/

Changes in v2:
- Remove empty lines between commit tags (Greg).

v1: https://lore.kernel.org/all/20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com/

---
Shengqiang Zeng (4):
      rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
      rust_binder: return EINVAL for failed ioctl argument copies
      rust_binder: return EINVAL for overflowing transaction sizes
      rust_binder: report EPROTO for transaction-stack protocol errors

 drivers/android/binder/process.rs             | 10 +++++++---
 drivers/android/binder/rust_binder_internal.h |  2 --
 drivers/android/binder/rust_binderfs.c        |  2 +-
 drivers/android/binder/thread.rs              | 12 ++++++------
 4 files changed, 14 insertions(+), 12 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261212-binder-batch3-2-functional-v1-20261212-85b8130c7a78

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259373;
	b=U7Swd8ivuajmRQG9+EQzZWMhcqK80JAeqD/++qmnyCuAncAuUJyqmb9Sm8mvPfyJAyDG
	 hvGVBlF3KsW/djC6Mbnoh5N5vtjR22wM/zp4o564TXlwdaUyodP2sGB+5lI4Mf8thum6P
	 CdQ6VDi4mbyr1QM7GKV7DqUjhIq60RF2d76SHHHtq7G2Oc9gegUa+NgpxRaKPlehY9aIn
	 ACB3Tmb/56GNVRraqgKNlH0mifmutRfoNA26NVPsV29+OcC6p+x7NisWBw1y/F1hJKTRH
	 1PPbOfwAWSHM3CGfMgqPhIbHSvXdkLpf3SvjCVisLAOm5encPa5x2zRWgKU5UPaNryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=90IVn1qvrWp+F3oK91SFJFccO4NTUNnOKDcGeILCQms=;
	b=QnHmhjAsAyMg9sCK1zC/j+oogo2AwLY4xH7Ulw1RC6kgrHbmTw14HkExGyQ42hpztRkr
	 yIvHjFt7gvmRhb6giUqESKlE+87g4/b4r4rI6fCoXxSK8J5V86WDi2iWDZtvvIJ+9jZxN
	 gjSfmo0l4UkM0FBdLBHWoZaP3N292qNIQZkX6rlyQ8wTt9BDRZH301JZ+4EC332GiWgdW
	 U2im0rfG0KDpErdUdJXXtS0OE03jiXiKtddb/ScSC9NY0EF/ba5WHv77mnaieZ4Tbhgw4
	 5LsrykpPUmMShwxR/kqwldtg/1cYj2+ZdrR70xXXEyNgkgnTTPieAKr5LTYhcyjPU+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yft98sWf;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B7B606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B7B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yft98sWf
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b92bf1fcc6so6272a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259371; x=1797864171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=90IVn1qvrWp+F3oK91SFJFccO4NTUNnOKDcGeILCQms=;
        b=Yft98sWfrabkBfxKOlEFAvzJIc+aqfjl0412i+3PtkDbLLG6j+mC2Zhv23GSc9r5GA
         5CPQID1DKGnRyYJzEDK+XCkCrziXU2s/DXwca6en8cXPhWgvMHL7n3b0SDEhTGWMMWJe
         A4aZ2kJhdCJqeTnV3aWEtWhsYONR6G6d2JND8nQaPbxO4f6Fb1hiDxxRpJ7U2chiP3QE
         b21SZfPiHvdcj5v0v9NdrkfhYT86HsE14SuoJbi06jrzekejj4FuQy1uho3C60P9eCWx
         GPc4ksO4cEcLp1pOGn4H/O+eEufTb5IhCCCwqek61ekwOJKCsRtDlP0aIm7rilw5E3vC
         dF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259371; x=1797864171;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=90IVn1qvrWp+F3oK91SFJFccO4NTUNnOKDcGeILCQms=;
        b=m0a3F/Yet0VyYg7i/kNkYPgYR3ECvgvIhLBm5lGqD65uZnBE1rZ0ZNeQfK+yCRLHnb
         B42793gAVhEjpJj5XV2l2vayeo5sb+KIGropW2cCFcdFGgbP6/hQ+hJZ2IiDJ4ABxw4y
         NsUjZRf2lL/ZExSPreeXlxO5Sbn4tc5P77vmG0z0iSVdF/R8uWyIc5KHk/cOOFRBS+bi
         Wc+m8rVo3+zCxBgpjhKNQIcCc0Wc2qMZtXHDFOyrMKh5GSh8k2/5LVOstWeTcqod6NYX
         U6Hl8NBT1XztzhVdwhApd3UUHdgJ4wU3KWKcAc7CQ03KUpebSeU6+s2Q6NFmN17GdJGP
         440Q==
X-Forwarded-Encrypted: i=1; AL+hErHQZ2ZDrmyWEjBXTtbvZz2TvD2gT4+21Zm6GJwVLhnfY1q7vwcf1TCoytSFxZcEaqYjVe5Dfu3LMGYcZz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7h9P1DL7gY4PtOi8NPjFB76o8KB6L9lPuFLtqcsEcDyOE02m0
	PshKoIKQ1XM9U2feg1dVrxKnWq3TkoWrdCXEJy3StEVq1JwZ50CoF5D7
X-Gm-Gg: AZFdTZdRpV485DomiZtJ12YMxA+pnet433ISQUN0DqVRV15suWk3zyzasO4Q6mSovHp
	JZddkrOmlKIjQsZrZp/fiEZu/lAZxp0lIdhiNtWssk6M0afGXP3F4amusrLoZ1pHgmusXe83D2S
	o5lWfQRuPMUs1HBqUlP+EYjbp+IU37u0BMjWXUyvAUypOXAyli1rBfsPvezVfpfij6IzwloAqSQ
	jiMKM3fdboFIKx60vDNHtL5RHwcINNQuNn7iESQcU2tFa0PybswBzUxaGqkkvvurqG9/jjNe7ln
	0tkREC5E/UuQGxuNRzWgOtghfBzCZLXE7ch5DkaA6d7vxM+17R2jSG+ABKtcwFZ6LhiRyfHJkYS
	Jvwn1HPI+YcLNbApuX8pkZerky2V/hgrw4tXv36EwdCXSYN7TiWEYgKd1DaTOzgS/E9UTMDhsY9
	0NS6iECuJGjSJ2criAXmxj7dhuCd6bZN2HgY6U9rwyiEGQio487a+I6V6yzgK8dIA+V6DixHV6D
	ue9S1UQ8DsEkD+R3GWF7P+Cla/cOM21d48BVazYtdLeKwdlvXN18D6HRH9+OUYd3oc+HdGOpEBD
	oxlxURozOJc8NgMQL/9axuRcTdMNXQIt9pfULfGPdK6zTzoZZ3/CrNvPGIDCsCM9oqYQUCMyQBo
	u/g6X3jvy5Ukzcop5rlyDOqErKfgo/NRrkGaqLYtqd2s8Aqc=
X-Received: by 2002:a17:90b:3e85:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b8ea024a3fmr5220940a91.67.1797259371354;
        Mon, 14 Dec 2026 06:42:51 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:42:50 -0800 (PST)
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
Subject: [PATCH 0/4] rust_binder: align userspace ABI identifiers and error codes
Date: Mon, 14 Dec 2026 22:42:27 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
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


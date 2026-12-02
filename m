Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203425;
	b=s4RrHDL+w/32LHZROL/enuAa4vlBgh96Cv0EwVXIZyMk8+4+eqXtxKCm1hbdmgUqxbeB
	 1CMo/l5Qbwllt4tUH4U1bRRuFvjlN4BDTmVk4ml51wOMtP2R9pE8SglgJcANJeCsR1sO3
	 bxrRgtsNh0VzpfxndXmkiQEqbMulYyWJ4eGt41ietA2vGvh8tJRuf2DZrq3+YHGrhs/6m
	 0LhUy144nLxUfbzAFCsm8MuXH4ZNQQP669qBZK4hCnDp+oDnxDgBXRj88+wP2BsZptFle
	 Msc3vHGi0mFm5xUfS6533cU0Cqqr9oBAa0j9Ag5o2IlqOM5c83ATiwI3rV4WR+vTghQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203425;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=83EFdatTKiKTZEx8EgCFuKSuwbcnSwiVpUP9jLnJ/r8=;
	b=xuL50jeVcqtP3TYSrS8dzIkj6wQJyz6ksjoXIz51tDQ+jah6GhXTkqSF4sEY+wdza8C7
	 pU1Qcj72427VqOLOmPCJxQNLfN7XBNX+dShbftk8ja5qedqdL7G25CNGpr4Daa6GsqpvZ
	 Pzmc9xW4t+dGAchiL3Ysgsb6+obpPewxORmaM9aPmk8/qIKTmSMkaVfvd//4ZUY9WMpFu
	 yB9lASMZMTk1eCLVd0/MTIvZHWDlvXzpD/MIU+eHjDyNzxyVwH07MgK53mOZnZiC2vUTZ
	 633qVPMqzRhGHKZdlNjZnefgzBy6814shfBjtMFyRZAqcfhbmWCUtOX25m3fvJ7nhtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=IRzNA3a3;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=VUHZMsit;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2439C606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2439C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=IRzNA3a3;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=VUHZMsit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796203421; x=1796808221;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=83EFdatTKiKTZEx8EgCFuKSuwbcnSwiVpUP9jLnJ/r8=;
	b=IRzNA3a3gHc2mjev4kmfmDdm23ABasJOtDLUWbVQsRCnC9ojE1ggKEexhtiYqwpZ+tzx5sOH0S+g+
	 qaIoLpLaU6I4Cq6/v3Ty+cFfZGTrYKWibmpJhIg1K/EVCeyjT66d9YMVk5i+65ISerFkQoCo3xFUJ2
	 YmWa5s0614ovhsOTn1O/ADLWNP8Z5sb7dzZrgrcDhBdxJbKLQ3wdd8DbrwvJyj9386bd5s1mrj1lZ2
	 HZxUOyReywCRpV68lRusq9Ihh3IMk2puKnXuclkGBSI6qhI24jM85y2/7E4faBiP1kTSL2VMXS0M5S
	 zy5lB0uJXf4kfhbiL33G20gxtXu+5eA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796203421; x=1796808221;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=83EFdatTKiKTZEx8EgCFuKSuwbcnSwiVpUP9jLnJ/r8=;
	b=VUHZMsit9iY+o6avGxs8v5pSWWJ/mfJPlLyxif/kh6RiY7a8XZXZLp2xsqAASpEan4u/9qInsiiOo
	 WY5K0ViBg==
X-HalOne-ID: 0bddaf4b-ee32-11f1-ba1e-ada7ea9cd1ac
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-215.cust.tele2.se [90.129.126.215])
	by mailrelay6.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id 0bddaf4b-ee32-11f1-ba1e-ada7ea9cd1ac;
	Wed, 02 Dec 2026 09:23:40 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Yury Norov <yury.norov@gmail.com>
Cc: Burak Emir <burak.emir@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH 0/2] rnull: support 64K pages
Date: Wed,  2 Dec 2026 10:23:30 +0100
Message-ID: <20261202092332.136789-1-vitaly.wool@konsulko.se>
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
Content-Transfer-Encoding: 8bit

rnull does not build with 64K pages: NullBlockPage keeps the status of
a page's sectors in a single u64, and a static assertion limits pages
to 64 sectors, while a 64K page has 128. This also affects other
architectures with pages larger than 32K.

Patch 1 adds BitmapArray, a kernel::bitmap type that stores up to a
compile-time number of words of bits inline, never allocates and
dereferences to Bitmap like BitmapVec. Patch 2 uses it for the status,
sized for the sectors of a page, so that a backing page still needs no
extra allocation. This also resolves the TODO to use the Rust bitmap.

The series is based on rnull-v7.4-rc2 from Andreas' tree [1].

Vitaly Wool (2):
  rust: bitmap: add BitmapArray
  rnull: size the sector status bitmap for any page size

 drivers/block/rnull/disk_storage/page.rs | 44 ++++++------
 rust/kernel/bitmap.rs                    | 91 ++++++++++++++++++++++++
 2 files changed, 115 insertions(+), 20 deletions(-)


base-commit: 9c0fceca4feed5f1056f55abe9c7c70731402776
-- 
2.39.5

[1] https://github.com/metaspace/linux

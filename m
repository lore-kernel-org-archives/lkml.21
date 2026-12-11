Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955835;
	b=arhoMSFuWcBIk0HziZeAhaSWWzAlsYhVGTXqi/FURVMQl0VwoQV6eCeqcJ4gUq52w9jH
	 xBCTb6LNvS0NcbY769zoQFKu7EdSKRNTM2b2YdorZTer0QJRNP62jb/+66RwbJs1hPV/a
	 KnYikEHESCAdazCtktMEgTQqb7l9ZO65Cs1ZOZ9nGjloP/+G7Gd16kpBt/jKEiK9VUaxL
	 1yckzXArnbfJziVHX9NnPmhTBC0MPU8OhRRnWsRH8iXsts+OoK+4LBTgjnvmIL4itQ5MU
	 nSpLnFowaK6cCYqx0PGxq100vxv71N6bxIMCtt3O2pkIU4s7InzY84v4oYzoUs5UBbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
	b=L0huRWNxV/BxOrqkuLsxRg/hCCI9j/ioIb1kI4Ioi+v+wekCn5z3Ds66+658CpEzME6c
	 qWvMhCjsulmSBYkzBBGhN6WNpfGYzZe3bu2N/eQmxpTHin7Z4cvWM6N2DnuCUxXc2uthX
	 8Rnihk/UcbfM1lF9h779JjJOUmj0hncdi0dx30Y69Gz2rNquX71NQm8HMF6wZngfdJmzW
	 rK0Tl5JJ6MSMFGPm/nk8WuR2XgM7WXLwyXrsoiVJ/icXaSwXq4eWGJ6NfIT1sgHfSHf7b
	 h4kwwVDxqYY+k/voeoY2pwY/YK936IxBSgJ6RQJStOXI+D8C3mlqF03mPownQrTGZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tgBnawz/";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD66606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD66606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgBnawz/
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso392025c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955834; x=1797560634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
        b=tgBnawz/rLIIbOA5cozEQkmGM50dwUQ00MiF3iCMLtpXlntsAZykYA1lc8nFWVa9se
         VpHMBadBGZkniLOTv2SjKb7h8QiGiu0OXfWAK2aXic72/JnzRuqfN24SHMHB7Ad6W1yE
         IPAvXQjBJGWce7tWqytMmInJXgOYttz9CNrNdN1aZc/fmaYvuUtyzhZ/DaTj5KbkSLT4
         mRRgSJjO8xz5LlxFiDkVJ/9s5SldXV945Y+boulk2N7ytrALfCBYMRBUJfN611aw/3Gb
         zSGej3aNJZwiw+Km+R1cHMvpWr4gu348XY1xpK0QwnOjItDw8fvLNHkfWxPc4GUZnQxk
         EF+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955834; x=1797560634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
        b=iqe7PbFTT3+h71V/6gDtUtIIfQahH2dc5T1Y9ki6Gdz4sTWxy3q3Ggm1VLJiXiVPxC
         J2IOSHhZwZIIpbGatXszvCl0+0G704BimjNjsccAQJHM2uQTKRi+BYaIDBXdo17qi8Oa
         /gGF9NxLLRVIBO0GmVPOkSZmuQFSC108azJrdfxmdev9o7M35O5BMrb236seLodozYRN
         khTccc/oAF0rVizf1rjAhzrFd+M2jTG3/5+VIOSXq/8STo8iO+7JjbXJHMq1oKjkhDsz
         +OojM2tzRrlZ+EZBTRXoJaGOUBy/XBmQ/L0Ki0oGCjTa9kmDfdFlOaYioOCtfaT4akwW
         LWrA==
X-Forwarded-Encrypted: i=1; AL+hErFGCdW8KdXFrUcKwwuFDO18wa5cZGQjBDVv1UspYP59erVV7U3gSN9dhElulGWzJnyYteOHlUbTryunWZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VKZCh14SUYUIolSf+Wj1xPQ1nMsZ//2dTftVTaHI0viS5nGxZ
	xzbnEwH2s6q3vlgBuSubqmMizIeaX/JCJLHY9b7nn/ByX8G3nqxyHaVV
X-Gm-Gg: AZFdTZeOhe7mTEqquAllgD7bW5HmwiCHnIyxFEigx0mYLt7CyrdnCnxikVRqGMr4Dhd
	yey/b0Xirx6w0wPaW3d0f4tV6O8+Na3c9G9ves5H72jRI2xRUOKXY4ztlx5wRBmepuC3LPXamnL
	hvWBaMeLcwgvJ76e5ZpHXJyu99uL7pG8mjFwTRkeZ26oFCrZ33QU2Pu3n77AvJx4uSwG0NQGZR7
	nKDBTNXUtvK15y9GP8RF2NMpy6MA2W+aycWgzm882gpbvVMsXXQXfpjnNQpldXNRvwKWmTxfIII
	5azdDesVxAAerlU7Mnw23uJVrwSpAhXkdQd9NvVMrsbAuv/NtyRX5XHd8k5sfSSywdocmEoCTp7
	R1fmhOx7sDXVisWLHEB2sBfyRsFZk36E4ZsNI6H58vAGH+ubeEIclaNo5u+BLiuZhfDWjzp2+jL
	/ce40u3MHuy6wZOyzDmtOGeQ3gLN3UXJVOtZAWmCjLmUj44GWAMpoGEOyjPEzbUQ4VWZ2amPGz/
	bCVPRk4sYwK+u8MvY0LZ5+FGYR1AhcJo+qh75CNuoJ/74qW9IOfOv4O8G0dQHMtIm3CqXFhXVEO
	AaYQ9S+QvGq0fEjqajwjBq258Q9eQyM7cEx7Y8tBH3ntedKe
X-Received: by 2002:a05:701b:4189:20b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b614db0101mr1405580c88.16.1796955833955;
        Thu, 10 Dec 2026 18:23:53 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:23:53 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 0/2] nvmem: aspeed: Add read-only AST2600 OTP support
Date: Fri, 11 Dec 2026 07:52:25 +0530
Message-ID: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Hi,

This adds a root-only, read-only NVMEM provider for the AST2600 OTP data
region, for BMC bring-up diagnostics. It does not program fuses. The
binding patch also describes the SBC's NVMEM-provider role.

Changes since v4, addressing Andrew's review:
- Use readl_poll_timeout(), delaying 1 us only after issuing a command.
- Reject odd pair addresses and validate spans next to the read loop.
- Take the mutex during init; add __guarded_by()/__must_hold() and opt
  in to context analysis.
- Inline the single-use init helper and check the failure latch before
  every controller operation.
- Use devm_kzalloc_obj(); drop the runtime SEC00 relock readback.
- Replace the per-read SEC54 check with a probe-time NVMEM keepout over
  the larger of the CONF0 and SEC54 prefixes. The binding is unchanged.

The driver never writes SEC54 and assumes it does not change while the
provider is registered. The core returns zeros for the keepout without
reading the controller. I have not measured how the controller responds
to a read inside the protected range.

Two questions:
1. Neal: CONF0[21:16] is in 128-byte units per ASPEED's U-Boot otp.c,
   but I found no source for the unit of SEC54[5:0]. The driver assumes
   the same unit, a prefix starting at offset 0, and no change after
   probe. Is that correct?
2. Neal, Andrew: U-Boot's "otp pb" allows words 0-15 when a secure region
   is set, but this keepout starts at offset 0, so those 64 bytes read
   as zeros. I chose that conservatively. Can the header be read safely,
   and should the keepout start after it?

Testing:
- Both patches apply to the base and reverse cleanly.
- Host tests with simulated MMIO and UBSan passed: 8192 CONF0/SEC54
  cases, keepout filler, boundary splits, invalid spans and timeout
  latching.
- checkpatch: binding clean; driver has the new-file reminder and two
  parser warnings on __guarded_by(), which this checkpatch does not know.
- ARM W=1 zImage build passed. Clang 23.1.8 with context analysis built
  only nvmem-aspeed-otp.o with no warnings; the full kernel was not
  built with Clang.
- On B650D4U (AST2600 A3) v5 passed repeated, cross-pair and final-pair
  reads, 40 concurrent reads, and a 12-byte comparison with a saved
  vendor-derived reference.
- Not tested: nonzero SEC54 at probe, protected-read response, and a
  real controller timeout.

Previous revision and review:
https://lore.kernel.org/all/20261127025817.20090-1-prasanth.padarthi10@gmail.com/

ASPEED hardware clarification:
https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/

AI assistance was used for driver revisions & validation tooling. Patch
text & Hardware tests were run by the submitter.

Prasanth Kumar Padarthi (2):
  dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM provider
  nvmem: aspeed: Add read-only AST2600 OTP support

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4

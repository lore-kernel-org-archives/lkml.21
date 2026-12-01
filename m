Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140336;
	b=xSfuaaj93ybODHsTKx2LLTQQ8eGI/oRssSnIGE8A3MVOlBqZ1vAuCTFdgxd0f8mY9skO
	 5nMENplkNL7WIg/GmuUrzv+FZt1qtIigAmfS3b6cR58fy87eHgWyCmUJAGtHTgMRMHZx8
	 GfgnNXGMQt5ttgrQiKzS2P42hvYjPuc5v5U/5VHgPju90ESbFNLB6Z+ROwISpObhw4Nnr
	 0t7nnekL0ijh6p8YgzP+X6CjGK8UNEWa1u17LD8eLrivBpsEbjb5OT5JOCmgfUd/DFPJM
	 7K2Uzd6JzLNKVcfS+IsXYOJ0Z37nDSiD7H1NP0efFDw/cloP/Q0I7b1wCCqT4JDnvSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140336;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mRMpQHwqJjS/kh81FnFboeZ39h9LC2gwS5ARraVJtPA=;
	b=d3ineq3s5l+sw4OwpVMT770BsTyurpFze5ICZAx47E2/y4CNBp4W648ie0JWby2dhpke
	 dD+zuGPXH6zNubJEPOsmMprVNI6e4Vu+My5HrzwUzK4d04GQR7Bkc5l3D5v73Igp4YSZN
	 vtFcfRFoWzU52txXmS+OSq9BPPZbhnPAB+Na3C/j5OHZGqHmRg7G+VT/HfgSeNiDZB2ph
	 9U8cNh2C/abihfs1gpanoSnpujwbggWbKirVFiK0fcX7ruYktASWfn6PTUepEIPnDEWVd
	 WtlueLUPbpEWl4XeN+DIYM+5J5pcic5CDpxH0Um/ZQBIK203FaNhg64CpBu+OcAaiUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GfWBFZ5P;
	arc=none smtp.remote-ip=95.215.58.135
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F212606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F212606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GfWBFZ5P
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mRMpQHwqJjS/kh81FnFboeZ39h9LC2gwS5ARraVJtPA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796140334; v=1; x=1796745134;
 b=GfWBFZ5P78PSqyDRXVlRcs1rIe8jDuQdbJGnCIDaaDLrJ+jdCJg0ZcVkOPNxV8Egry4twLE3
 RdAlHDVNKjH0rEe7StI3g+Sh+3M52YPmnOjFu2rX7YV+cYcGu+q0AGSvpyOefHnt/MKNs0l2BVW
 Cix2g6M/EeK3P/5NIeZypDqo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fd4848b0234f2599;
	Tue, 01 Dec 2026 15:52:14 +0000
X-Mizu-Trace-ID: fd4848b0234f2599
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Martin <martin@rfdeck.de>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count and NO_ACK of injected frames
Date: Tue,  1 Dec 2026 16:52:08 +0100
Message-ID: <179614018754.510251.407796548731926771.rtw88-v3-patch-2-ccx@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me> <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev> <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me>
Content-Type: text/plain; charset="us-ascii"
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

Hi Ahmet,

Thanks for the test details.

On December 1, 2026 3:11:59 PM GMT+00:00, Ahmet Zeren
<niko3x@proton.me> wrote:

[ ... ]
> Ping-Ke, can retry over be reported for a frame that was never
> transmitted?

The vendor header puts retry over in bit 7 of payload byte 0. It also
defines a data retry count in the low six bits of byte 2 and the final
data rate in byte 5. A retry count of zero would fit one attempt with
no retries.

I couldn't establish when the chip sets retry over. Ping-Ke, does the
final data rate have a defined value when no data attempt was made?
That might give us something else to check in Martin's 80 MHz reports.

Best regards,
Luka Gejak

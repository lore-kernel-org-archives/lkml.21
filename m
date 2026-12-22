Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942883;
	b=Yeem7XoYnQjQq7Iq2X/ieW5cdDiiR540S93GqnM258bwJDB+268wgcZfmS2kYqQkW35X
	 29EYkcvbXUhx4AnvTP2G1Ylve9E4Qn9BnL3tzTddM/LLvgOft/SYXwo0dCqtnp2z29C5w
	 Hf54KRIrb/L3zQ5lHOxOPNeuMq5G7a9Tye5uqIXFU4K6SgdUFSSfy8FdEVyNSKnVG1DW3
	 JIQfHR3FnlVD8O39Eg6bIqBgHQtgoCzGRqmqjmdwbx/yMV+1awtYOaRg6ghPRV5/iGriS
	 Ob0IYVKjXpckotiyXMtzUohjf4tobld6rk6jqEzNjKhH2D0dmWoWZB7QM2ovMZ4KquQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942883;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C1wiI+lM7RiQQqEsAvfkq/Bb3GWbgiWJ4CnVjZffWAg=;
	b=Bi1Wrhd3LRRGF0o8Gga4xD5RUn9N3a4YgFDrLpItljpptyTgBn0yFKR7BaGIcy1kTPd0
	 A+mDSJAfFJiOS5bRFVSjJ8FhqTELd5TDra8tuTVb56IIIczP8p3LhvVn1brTnKvcxRUEm
	 82Hynjygalfu9J7eGueq/5PfSxBekW2kFfMAgR7mVcZltsi0dUofbA7u8G5VVlHc4i6ii
	 /xWtrr9Y2RwATIR42KVn6M8NkaPtZRbXZmXGqoeMsI4PIIW9/BpyvP7aLPjLS17O337nI
	 1wmJ/jhE3cZ/kimlow/jgy01iMgSesKB/NKNaW+fuM5So56JtrPn+S/Ib+UkEvgK/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wJe1Gxku;
	arc=none smtp.remote-ip=95.215.58.182
Received: from mta1.migadu.com (out-182.mta1.migadu.com [95.215.58.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACF8606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wJe1Gxku
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=C1wiI+lM7RiQQqEsAvfkq/Bb3GWbgiWJ4CnVjZffWAg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797942880; v=1; x=1798547680;
 b=wJe1GxkuSTNcgmUAnFhS6Iz6Bo/D+gBVd1dDXFR1ENRwvaCW4iZsGimW0hkzpDmERvV6yAr/
 GcONws1jPsWDBcwXwZX8S5sLfY6Z/vNugXKzB6ckpwzCm+05Sh9Ae/jYr+5MjXZDnBIzzQp2P7w
 Q2FhUS3CPomM7o5LJFH1GGeg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e92abb1a5dd55136;
	Tue, 22 Dec 2026 12:34:39 +0000
X-Mizu-Trace-ID: e92abb1a5dd55136
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 13:34:33 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: niko3x@proton.me,
 Ahmet Zeren via B4 Relay <devnull+niko3x.proton.me@kernel.org>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 Martin <martin@rfdeck.de>, linux-kernel@vger.kernel.org,
 Ahmet Zeren <niko3x@proton.me>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v4_1/2=5D_wifi=3A_rtw88=3A_use_?=
 =?US-ASCII?Q?the_rate=2C_bandwidth_and_GI_of_injected_frames?=
In-Reply-To: <20261222-b4-rtw88-inject-v4-1-c9bf511b7e30@proton.me>
References: <20261222-b4-rtw88-inject-v4-0-c9bf511b7e30@proton.me> <20261222-b4-rtw88-inject-v4-1-c9bf511b7e30@proton.me>
Message-ID: <F336DBB0-B788-4A24-8405-F84320739E85@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 21, 2026 10:37:10 PM GMT+01:00, Ahmet Zeren via B4 Relay
<devnull+niko3x.proton.me@kernel.org> wrote:
>From: Ahmet Zeren <niko3x@proton.me>
>
>Injected frames ignore the rate, bandwidth and guard interval requested
>in their radiotap header. Data frames have no station, so USE_RATE is not
>set and the firmware rate adaptation picks the rate. Management frames
>are sent at the lowest basic rate.
>
>Use the injected rate, bandwidth and guard interval and disable rate
>fallback, like rtw89 does since commit e96abe4fd7cd ("wifi: rtw89:
>consider data rate/bandwidth/GI for injected packets"). Injected frames
>without a radiotap rate are unchanged.
>
>Injected VHT frames also get the VHT rate ID that a station would get.
>With the default legacy rate ID, injected VHT MCS8 frames never went
>out on an RTL8812AU, while station frames fixed to VHT MCS8 did. Make
>get_rate_id() non-static and rename it to rtw_get_rate_id() for this.
>
>Tested-by: Martin <martin@rfdeck.de>
>Signed-off-by: Ahmet Zeren <niko3x@proton.me>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak

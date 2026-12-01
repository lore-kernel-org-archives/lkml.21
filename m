Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140336;
	b=0A4gmquSnrH8heJMAHLdxGiraKIwhvENTaiAeujVXflNhJuMChYpS/e1nXp9H+v5zARl
	 Y2bHuQVa7sJAugxzb3NUduz6IVcO6Ng0ThdQtmxlUAyD8Rgdwbbnr5j0FDbTblTJipFTa
	 tZj6w/GOROM4rVfgQmxk6bn16bfOhxw4MyD2aHm5C2G7Q48e3C/PZ3RJ+5XUKDyQdVQ4A
	 VMUFtgPT/r3lUwJP4MJd2XNtjiWS7tQJeDQuNKxb2Shs82zrT3yYEimVKmdhkfx+iAbAO
	 Rh7bC4SP3C62jR1FjAkzyVnef+cPZ/nZmKC6B98N1Oay4n9f8/Pj00mhrwbch5mS4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140336;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xz1AzvALtg/1QRnMUX6r9jlXip+Fd4Mw/A4CEY5Xa14=;
	b=vEXaO14aNbouVPZJ4CeQluw6czThSnu/LJtyFDf2d4qtSaaVVFPgTt+O8i4LBGq0NeYR
	 dU/g3tNyQxjtdnTIdZP1ZW/0iDNlYk7FDesjLSxoJk0S8YTXnTaPgsfsq5BHqQXrMGqPo
	 l9xAMVUZOF6PLOBhiRlOTWgIqoBcTfOpFc8ki6KBPmlwYJqeQrmkE/LuxJB4hkuvrRV+c
	 TtpOIEbf6k/N2JOQZawdudIjOqDUWB14UXzYFPvVzmryPss2khuLZZ4OyAqbaAT/j30LZ
	 bSQV45D3lPmrzVGg93FHeLnN4aSncWIHibluZ4XMrKb2uNNMIt99U+9ZmBRGKDdxsew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WqIf8bGO;
	arc=none smtp.remote-ip=91.218.175.221
Received: from mta0.migadu.com (out-221.mta0.migadu.com [91.218.175.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD2C606A338
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD2C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WqIf8bGO
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Xz1AzvALtg/1QRnMUX6r9jlXip+Fd4Mw/A4CEY5Xa14=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796140333; v=1; x=1796745133;
 b=WqIf8bGO21oGTo6nu1JsBEBI4DPTSMAtCTU+DTzBYUajWUcLwGEftOkRgInOcje246QL5QO5
 zTyxcdC3ETaTCd6F04ylK+hLz79eolxWg5cDNmG6P2dgvZ/HBXuyNUhBvvxrUgbGv6hV4N2XIQf
 4LH0xYrOnlExheW0sSR7lhkg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 718f8a2b0a991b07;
	Tue, 01 Dec 2026 15:52:13 +0000
X-Mizu-Trace-ID: 718f8a2b0a991b07
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Martin <martin@rfdeck.de>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count and NO_ACK of injected frames
Date: Tue,  1 Dec 2026 16:52:07 +0100
Message-ID: <179614018753.510251.16273693964176872525.rtw88-v3-patch-2-followup@linux.dev>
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

Thanks for checking this.

On December 1, 2026 3:11:59 PM GMT+00:00, Ahmet Zeren
<niko3x@proton.me> wrote:

[ ... ]
> In Martin's other tests it did: injected unicast frames to an absent
> address with a retry limit of 0 come back as retry over, and they
> reached the receiver, at 6 Mbit/s with v2 (one copy each) and at VHT
> MCS8 40 MHz with v3. The 80 MHz MCS8 case is the only one where the
> receiver saw nothing, so I think it's that rate rather than the status.

I agree that Martin's other captures show that retry over can come
back after the frame went out. The 80 MHz result still leaves open
what happened to the frame at that rate.

I tested both v3 patches on the RTL8723DU with firmware 48.0.0 and a
7.4-rc1 kernel. All ten unicast frames to an absent address came back
with CCX 0x80. rtw88 set IEEE80211_TX_STAT_NOACK_TRANSMITTED for the
four with NO_ACK, and the local monitor still showed TX_FAIL for those
four.

I only checked the descriptor settings and local TX status.

Best regards,
Luka Gejak

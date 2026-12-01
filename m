Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151722;
	b=h97Vx45U8oA9Bmmr7Mc0N+4IfRw1j0A9m1a6W8hcbzIFclwWjDwWRKuwLyRD3GOzR69V
	 ghEa8zZHaQ34TV70VWTax/YfY8tgJ2MqN5sBF4dpJwhycjNO9AI7TNPrBI0wCbO4hF2/T
	 8BosS9/X3SqPm1QPlpNgWlWWlGDV2McFJ15x1xW8uVEgSB+OANYIZrFHbhO1UEMIEfhtC
	 ZTD+xgfevvlE52gQA1wpZ3EIoaMPLGeR84FJDVJ5Q2Opc30M1VFGSqQXFqUzi9/FV2i7i
	 Z1BUVPWomgSCS4YVbsyt8QjaUmhJ8rkR1Geh1azJm3KiKsIGC+2ylVz5PU8GINBoakw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151722;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=KzR/JQD9hjZb/iybCHVGdmq9EULiZvJvKAc9HfN7+TE=;
	b=Amb1nAfej3ITTfpOhymFOUl6khhkPqz0TgwipP1lzQCU3ZyBLGEgKz7lalQmnSOjuYSy
	 LA/IDbkmfYyZqH198XjTlySoMh2+1F22TYcNoSRNFngUvMJ/ITOSo2cjuqYdmszqPymib
	 d2sJj073sRnUf7GApeVF8CPAin2hhGUITMQjNuPJikKsDpBLsvgHuYFf25awHB09UCmT7
	 dp/k69tKtFKMyzZdwkzQAluvTtTKDSfXoJ8v8E4MP8kXwDJdQGW6N1ntbO7XicLTBiZ6j
	 reMC8EnswFOGI8C7mq1oVR7Xyuf1lOREWAVMpFJWIQvcGQD892ECpWsWVDXHsbP6JSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=TdvDWByd;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E137B606A322;
	Tue,  1 Dec 2026 19:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E137B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=TdvDWByd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=KzR/JQD9hjZb/iybCHVGdmq9EULiZvJvKAc9HfN7+TE=; b=TdvDWB
	ydoDm6S4xGDGoxbRgJXNaTjHkYxJdyvCeXE6D+gsls6uhh0+lBzqBnxABccFMMQpPWESMx8WQzVzo
	10PNUR2pkfq6rK46+Dij39eo0FyrvS8iqlfA9bl3NUvIJJdQqjNsfRXw72LFOEtRCuggqVJGb9ixL
	CYoMA6yyautu0LB4rLGE6Z8+ChuIT1VAjjF0Bz434UnuuiB5NC3tb1Zvxt94rnfj8vDVpi4ynkFxs
	ZwE01oZSCCusuOP6YU7hLtFCvXBVK+zy82VGyGQbECuDHpqm50Ci+Zx/MB+UPfUYNkaQgFde03ZLT
	Ppgp8uCAZZDzT3x4Xqp3x1etUbTw==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xYT70-0001Nv-12;
	Tue, 01 Dec 2026 20:01:58 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xYT6z-000PqL-2y;
	Tue, 01 Dec 2026 20:01:57 +0100
Date: Tue, 01 Dec 2026 20:01:57 +0100
Message-ID: <20261201200157.Horde.pys6lNB6v7JanBQ-2MHPLkc@mail.your-server.de>
From: martin@rfdeck.de
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ahmet Zeren <niko3x@proton.me>, Ping-Ke Shih <pkshih@realtek.com>,
 linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count
 and NO_ACK of injected frames
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
 <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me>
 <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
 <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me>
 <179614018754.510251.407796548731926771.rtw88-v3-patch-2-ccx@linux.dev>
In-Reply-To: <179614018754.510251.407796548731926771.rtw88-v3-patch-2-ccx@linux.dev>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.6/28198/Tue Dec  1 07:26:42 2026)

Luka Gejak <luka.gejak@linux.dev> wrote:
> I couldn't establish when the chip sets retry over. Ping-Ke, does the
> final data rate have a defined value when no data attempt was made?
> That might give us something else to check in Martin's 80 MHz reports.

I dumped the raw TX reports with v3. The RTL8814AU uses the V1 format,
the RTL8812AU V0.

- RTL8814AU, freshly loaded, v3: injected unicast to an absent address
   now goes out as requested: legacy, HT MCS7/15, VHT MCS7 NSS1 and NSS2
   at 80 MHz, VHT MCS8 at 40 MHz, one copy each, up to 4 with
   --retries 3. VHT MCS8 at 80 MHz arrived only partly (26 of 50, none
   with --retries 3 in that run), VHT MCS7 NSS3 never.
- Its V1 reports look like "0f 08 4N 00 00 RR CC 00 SS 40": N is the
   retry limit from the descriptor, RR the requested rate (04 for
   6 Mbit/s, 34 for VHT 1SS MCS8, 47 for VHT 3SS MCS7), CC a small
   count (1-2, 5-10 with a retry limit of 3), SS the sequence number,
   and the status is 0x40 for every frame.
- With the RTL8814AU in the silent state from my last mail, no frame
   reached any receiver, but the reports looked the same: status 0x40,
   the requested rate, a small count, and NO_ACK frames reported as
   NOACK_TRANSMITTED. The same holds for VHT MCS7 NSS3, which no
   receiver ever saw.

So on this chip neither the status nor the rate in the report shows
whether a frame was on the air.

One correction to my last mail: what brought transmission back was
setting the interface up again on a different frequency (2.4 GHz or
another 5 GHz channel); just changing the channel with set freq
doesn't help, and only a second setup on the same frequency triggers
the silent state.

Martin


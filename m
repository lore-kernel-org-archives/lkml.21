Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073374;
	b=Iey7jV3N59E/hEROIznWssBkDOWDovodyrzyBYkTXNq+yJ9ETwn4jxIK8Y57ZNSOAQu+
	 SPll30F1IuU5nnhUydAxBlzoPzHkYfOZtSkLh2lOMGNx7WiuT8l2p5cUCigF12qn0EyQE
	 GcLOh6jOdjGP8R2SX1vaS0wCcWhLmdsxr0nwqX9JiA913FwJi+QPY5rn69bNByPxrnF7+
	 /esb2Rt0y08Pdmsu2jaDm/aPwZEZm0bH0Q4koTJTNp766kGWj32ENelmXN94stBUEp7/b
	 LgWG+WEh3I2QVo3O/JeqQtXa44ggKtI8VnNM4LcQy1vhmvoOMVHOcS8I2A6Vi+wbESQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073374;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:User-Agent:Content-Type:MIME-Version:
	 Content-Disposition:X-Virus-Scanned;
	bh=RuFqwkG71bwGv2Os2cWCjyDQuWONOwTPVdAN7jnIcf4=;
	b=oJitz76iMmmMImjFCopbx5zSRn3vnWsEdQnVuFLTLbyu/slNKXhUyRWgEn1tMH9ZfcKq
	 +Fhq5D/w7tJ5PRzxnRmQjFkf05Lm46wftK1cEqsxAKUHpBu87hKuU1IYiB9PNc2LJnkS6
	 7qlgxxavyBSDGJUxSrOA4lAQA3hEMeouv+ZYunzteu+VHmnkM0xYduv1xHIazF0SYQb4f
	 r7WTuCv3xSi3U0e+4cXUEwoSX69XghYpM7IJVGbrqn2C6ZiBjRkotkUEnb5gAMh05z6BJ
	 J0aCRw66zYsmVVzUxUyRjxYzxF5pH77LB6kesmaHKgn7lhbBFvzvNgcII44Ve6r105Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=PwzOzOxX;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1EA606A31A;
	Mon, 30 Nov 2026 21:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=PwzOzOxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:References;
	bh=RuFqwkG71bwGv2Os2cWCjyDQuWONOwTPVdAN7jnIcf4=; b=PwzOzOxX84sC+0No5qyZKOgkv0
	Swk3GyF4W30vbdRUbi/dH3WOUi2lhmtLluUGjpFXJRfF/dsZdrpL3qbnYw0GWd4d2yKxdCK4NbP4S
	3cQvH74oNYfeqr1H4zPBo7rY0btKhHTm0pkbbtuzB9amZPAxdSDVu4m493hja89eH16SL+Hqc9tEE
	62PXw/NN62EKnqNp2/lOJ9RsPd91UDPBvSIDTfOZP7dVyKwHQ2VIPrZci1PXmqhqVXXJR4RG4VViR
	29CRi8jaOaiIYKRGCIh0+bbp4iKanUXUt+W6Sv3RTqhCCPMoQu1Qp9pkS/zXdmgCJ1Dn3SczAYldB
	BgurnScA==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xY8jL-000FbJ-0R;
	Mon, 30 Nov 2026 22:16:11 +0100
Received: from [192.168.0.31] (helo=mail.your-server.de)
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xY8jK-000P8w-16;
	Mon, 30 Nov 2026 22:16:10 +0100
Date: Mon, 30 Nov 2026 22:16:10 +0100
Message-ID: <20261130221610.Horde.eFHjZseA5_cEXfOmVYWbspd@mail.your-server.de>
From: martin@rfdeck.de
To: niko3x@proton.me
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, Luka
 Gejak <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 0/2] wifi: rtw88: honour rate, retries
 and bandwidth of injected frames
In-Reply-To: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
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
X-Virus-Scanned: Clear (ClamAV 1.4.6/28197/Mon Nov 30 07:27:54 2026)

Ahmet Zeren <niko3x@proton.me> wrote:
> Testing the v3 changes on any rtw88 chip is welcome: injected VHT MCS8
> and MCS9 frames, and the TX status of injected NO_ACK frames to an
> absent station, which should now be reported as sent.

Tested v3 on the RTL8812AU (rtw88_8812au, USB, firmware 52.14.0,
Ubuntu 7.0.0-43), injecting unicast to an absent address on channel 36
at 80 MHz, 50 frames per run, with an MT7921AU receiver. I did not try
MCS9.

Patch 1:
- VHT MCS8 NSS1 now goes out. At 40 MHz every run, with or without a
   radiotap retry count.
- At 80 MHz only with a retry count: with --retries 3 the frames arrive
   as VHT MCS8 NSS1 80 MHz, also with short GI, and most first attempts
   are among them. Without a retry count, i.e. a retry limit of 0, no
   frame reached the receiver, although the TX report says retry over
   for each one.
- VHT MCS7 NSS2 and MCS8 NSS2 were not seen by this receiver. With v2
   only the RTL8814AU saw NSS2 frames, and I did not use it this time.
- Legacy, HT MCS7, VHT MCS7 with short GI, --retries 3 and NO_ACK
   behave as with v2.

Patch 2 (with a debug print of the CCX status in
rtw_tx_report_handle()):
- with NO_ACK: 50 of 50 reports "status 0x80", reported as
   IEEE80211_TX_STAT_NOACK_TRANSMITTED
- without NO_ACK: 50 of 50 "status 0x80", reported as failed
- The TX status frames on the monitor interface still carry TX_FAIL
   for NO_ACK frames; that is mac80211 without your patch.

Tested-by: Martin <martin@rfdeck.de>

Martin


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101520;
	b=iVETBWWiCgFgXpmR89dBuh+7cPCfEL7vZfdEfxhHaLZyPa2ZWoJT6NtvqIMw7CkyzbJA
	 dC7PKihggB+foT91kqpjGxdp4egd8F6erX4V1pRtmbzcAhrWfI/LNbZ//1t4P4h/cuh+F
	 UmvC+6XZM0hoGeYHOehi3HaG2nJWJQOLv42+nV7QS834DFStKLUrfTbzOhiWmG/tyn7lZ
	 VoRVTUNIcgnMEdRIuvMbbkRWEqdO1MJsr3ZFihx8U+CKQZQHKnFjSTIbW7d4ncae2dlfO
	 FW2ZdnjevIdQeo2e89dtmVXL8DA0kbsC5QQ3XcuzTJKi5q+BVvsgw9oyQp19cxyuKlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101520;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TuAlOef1mFqpo17S36JUWXMT3nu5piENuBRmR6EyZaU=;
	b=on6VFp4wF4xsGSrRtS6I+NlLStorB0D9CLES2ZoZ+io3wS1P4eTeU1vYJGan7QFCruxh
	 Yu/yC9v21hcGTEskLSKhfDlkvzZ3aWoVETo5VKXu3fDFPe0ul7eR2LWoFHcTiZkZfurbj
	 zCWRR1LKUv7vPZ41a2nVgq6LTSEVmwKO/Pz+tYH8R2mnMdsIvLstH7ijvN+yv82xz0cSe
	 HNO0bHu5XCORF2nxPlmsUulccax1vHoS6OaiLOZBJnnf6wziBHgjRjl4pZLSOWHNDoMed
	 dBnYwB43Frp8LFCTKIcQV1pMZwtKmpVBH0nCWwxWexXTeCGMMYuXbl1oapiK7MJYYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lMOocit4;
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C04606A322;
	Thu, 24 Dec 2026 08:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C04606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lMOocit4
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798101509; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version;
	bh=TuAlOef1mFqpo17S36JUWXMT3nu5piENuBRmR6EyZaU=;
	b=lMOocit4rPo7HI6HOySnvlL769C6ZMZajsJb+tPLUWh8mLZxmVhWLF5b5evGqJ4OlBv79vXfVptgqCpEkvNAZXTSEQsoQ9nV1LgYOWr5h42OKLq3+52Q4BCFekNQ85LKmodlmVn6de7/oQe2za5VAB20MhJCIHhRZgkuLHw9YX8=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1074543|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_news_journal|0.0089806-0.00438277-0.986637;FP=12660691473659882878|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kV7Ibqb_1798101508;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kV7Ibqb_1798101508 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 16:38:29 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sashiko@kernel.org
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: slicoss: reject transmit completions that name
 an invalid buffer
Date: Thu, 24 Dec 2026 16:38:28 +0800
Message-ID: <179810150823.2952184.3253882718293864652@xiaopeng.com>
In-Reply-To: <179806447005.179043.16682569631432878713@kernel.org>
References: <20261221102054.757760-1-guozh23@xiaopeng.com>
 <179806447005.179043.16682569631432878713@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Thanks for the review.

On the [Medium] point: yes, a device that keeps posting descriptors
with a non-zero status and an invalid handle would keep the loop
going, exactly like the pre-existing !buff->skb path already does.

v3 posts in a moment and closes that: slic_xmit_complete() now gives
the whole loop a SLIC_MAX_TX_COMPLETIONS budget of iterations instead
of counting only the frames, so the skip path added here, the no-skb
path and any other continue path cannot keep it running in softirq
context.  tx_packets and tx_bytes still only count completions that
complete.

The change for a zero handle is deliberate: before, the loop ended
without clearing the status descriptor and without advancing
stq->done_idx, so the same entry was read again on the next interrupt
and the completions behind it stayed out of reach.  Consuming the entry
and moving on is what v2 fixed there.

The pre-existing RX length check in slic_handle_receive() is outside
the scope of this patch; I will look at it separately.

Regards,
Guo Zihao

pw-bot: cr

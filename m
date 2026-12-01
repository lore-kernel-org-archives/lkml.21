Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112849;
	b=L8aIcDGzI08PZMIEigfAGXAJGVXv5w2N520cVlW21VHpeQVjY/b+nlqtC0Jy7ADvW/2N
	 9UmtNgzWV7ti7bAyuKeY3WwcIR8bt+9sEOIPuMe+RCZuQpN9bBh9fr8ETLsfgAxnrUv0O
	 E7c3gqFX8gqnJlLGSgGna9VLcC60Kbz4mk5nPezjFkCVuc4YWv5J8PwBZ8Kgzbs01Tcsp
	 NpQT0Ra1qm6zxd6xiDVV8x8he1va+ulY+57lvXIyyqwRE2Hhvy9xMpLyZFUykHXTZonnT
	 9YLvTXTZYbILwKbiUIOX+3JkQ1q41ZthaXsBPYF6E8hH7IRDKG77Fgv1U9s+6qEmHAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112849;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=u2rsbRFn8VAKTQTkaxo+ucw7lavAwTLYlgnEDm4g7Y4=;
	b=WnAj3misNyhTgNO7CKz8aAFLOI/ZGH7YgkM53CqNM2GFCYjO5KZWDx4c0aIgp2UIbaYY
	 n2FXpEOteU/MJbyHZD917zojiCoZ+4/jostlcB/Asy2FdPvt9R5BIm5HUEiSSnphBXzCi
	 llOOK1d5v4TQNTTIRA7bQkN8XIX2qDrXiHhbaEfOPChHkX9Fu416GAwfefuzXpBOmg2uu
	 gidJlB0bdjFCFbxJB0OaElTgbZvStmfAwPqpPxO5OaOWl6SKabYxBR4HmCht4RtigIZ/u
	 GjhbHRyrxkYVV+ANMZ6OBMa8GWGwXT2CiCML7vXdxrc2WY015UZeWdqfvdUmnhzZkVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=h+gUV0Ki;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D6D606A31A;
	Tue,  1 Dec 2026 08:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=h+gUV0Ki
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B18DURY04089741, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796112810; bh=u2rsbRFn8VAKTQTkaxo+ucw7lavAwTLYlgnEDm4g7Y4=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=h+gUV0Kiwmnmx76rsFYUmCBj8TDOJTDVqPgQ5UEWt279poMHqSeoOMBFI2tBjHJhM
	 xN/QLZlEs5zwo97PlHsvY4winAIgmHWYlCfqmedwAdLVf+X8LCjIuKF01oFDWVfKFE
	 h1RwB45W3F51CgX5SsrPMAvGd+rkTPu2LC2guW2NZ0D9kAlEmJkwWGRxk0dutFqOTN
	 8Fux/cFk3Jsr5S1DbfpqCqEszFLG0mmHgaGqdonthialEdD81j3KiRzGSQwrAxYLKI
	 hSO0YHRasWvSQSiLYgaKzgLi3BjosMMQu8rEMmeRLtmJ29LYmTXHMyrlTce8QQbwSe
	 t78btRSBwD1TA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B18DURY04089741
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 16:13:30 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:13:30 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:13:30 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Tue, 1 Dec 2026 16:13:30 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: Luka Gejak <luka.gejak@linux.dev>, Sascha Hauer <s.hauer@pengutronix.de>,
	Zong-Zhe Yang <kevin_yang@realtek.com>, Tzu-En Huang <tehuang@realtek.com>,
	Yan-Hsuan Chuang <yhchuang@realtek.com>, Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>, Brian Norris
	<briannorris@chromium.org>, <linux-wireless@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <mehmet.fide@screeningeagle.com>
Subject: Re: [PATCH rtw-next v4 1/4] wifi: rtw88: free the reserved pages of an interface on firmware recovery
In-Reply-To: <20261121191528.591334-2-mehmet.fide@gmail.com>
References: <20261121191528.591334-1-mehmet.fide@gmail.com> <20261121191528.591334-2-mehmet.fide@gmail.com>
Message-ID: <d0a9ebed-77e6-411c-92ed-3a10f06478cf@RTKEXHMBS05.realtek.com.tw>
Date: Tue, 1 Dec 2026 16:13:30 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mehmet Fide <mehmet.fide@gmail.com> wrote:

> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> After a firmware crash, mac80211 adds the interfaces again without
> removing them first. rtw_ops_add_interface() then reinitializes the
> reserved page list, and the pages allocated before the crash leak:
> 
> unreferenced object 0xffff0000cbe22c60 (size 96):
>   comm "hostapd", pid 25545, jiffies 4296463067
>   backtrace (crc cbdc21c4):
>     kmemleak_alloc+0xcc/0xe4
>     __kmalloc_cache_noprof+0x234/0x3bc
>     rtw_add_rsvd_page+0x38/0xa8 [rtw88_core]
>     rtw_add_rsvd_page_bcn+0x30/0x58 [rtw88_core]
>     rtw_ops_add_interface+0x144/0x2cc [rtw88_core]
> 
> mac80211 zeroes the driver data of a new and of a removed interface, so
> track in struct rtw_vif whether the list was initialized, and free the
> old pages when the interface is added again. Until then the pages stay
> on the list, so a download before the reconfiguration, from the beacon
> update work or a WoWLAN suspend, still finds them.
> 
> Fixes: 5c831644e1f4 ("rtw88: handle and recover when firmware crash")
> Suggested-by: Zong-Zhe Yang <kevin_yang@realtek.com>
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

4 patch(es) applied to rtw-next branch of rtw.git, thanks.

b22d61136fb1 wifi: rtw88: free the reserved pages of an interface on firmware recovery
c1e968259147 wifi: rtw88: report the frames purged from the TX report queue
4d66515a5974 wifi: rtw88: do not drop stations when collecting them for an iteration
22b34799f8b7 wifi: rtw88: reset the stations outside of RCU on firmware recovery

---
https://github.com/pkshih/rtw.git


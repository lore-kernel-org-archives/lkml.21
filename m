Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590395;
	b=BVT79CDTc7sE732lHACJ15YTnLyCCJundQ/hd0DGm2pCePnH1kYZVtuXac9atRrnDVea
	 CARoRa4yuKTE7LdBC5ihYYXuFiq6Jmi1esG1qs8cU+eKlN/K6u1fJDRHyPrXjLdIq2d8v
	 Lt700+LEFdbCmLMlyqBRPfhmi4Ib+HmB0S9H9L17C5H3dWkjPwVQIX0GU7elipnla3RsM
	 62zPwRcEkZDfcyh2BSg2Z3AzZKsjgf3WevyrGexwYiNda3hjZqBfsDON7ilShVMoQ0wRD
	 7iS1/DEBATYKLpNchU++tDYhT2vzp16HEHyjpNqiNCxNAgV5vOMLfnUDk86h+bBYSYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590395;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FUapOyGDsOeeAAuUGYn09WyJHOK8di6RHZ6GOcHRNQ8=;
	b=RK3YBL5rnaDUbglwSlGxvYOQuVnH18YQJf6iWdea9MsXSHFJ27xMaApBl7EMPXLRwbhq
	 w7f62Lpw1lnT2Hlz0fC2cJVTak0q4tJDe3uV/6yu3d4FkWk13nbZWhlZ8ky/Yph9tQbTp
	 ZfILpUi5WI0Hbso6FJwceheSmWJ2h97VRarryDhUXzRwr16ksmanbi2++WdQu7kNicf2b
	 TG1/n1d5DCI9aDQYdK3ibyoZPB7mJeP9EBQgRF5+fq4jO4tiCY8qvxkHvEZYjRPL9Sv29
	 LpBhu6tIiUNB5NJ17AC3+UYSmw9ObmAUHG2ht7y/UvkGEHRK8b1nPzogshu4t2JoqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ttPcSM0o;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3D6606A31F;
	Wed, 30 Dec 2026 00:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ttPcSM0o
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU0Q90R03717211, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798590369; bh=FUapOyGDsOeeAAuUGYn09WyJHOK8di6RHZ6GOcHRNQ8=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=ttPcSM0oQLJbdAjOHpy9QoxY/6Q5aQUeUK1mQqs39TIfTANbAVbnudnEFDD/Z0vhd
	 PTT29qrK0JknSbuxcXSDF5DcT3r4ezTbUR4fPotQU20CVx7DQj7xv1b8OxqFFBrTu5
	 VNfLzgZQU2k+7PpzzQHucNzBwZtwqFQio83I7mfocDa+5LyCYIZic3ra4r/kPzDX7f
	 neDo3w64tgN3AUnpJp5pW2Gq2/w9sjPDPfXf2QWYHwCd1vvkfcbyKR3PJp2NF5NSH+
	 yzsTR7Wopyo8X7i9mJ1ssN3P8kUztiwIGGuNazUoe0qjJPuO0YnNLyJ+rOVyxj93t+
	 irzXiR8SsMxqQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU0Q90R03717211
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 08:26:09 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 08:26:09 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 30 Dec 2026 08:26:09 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
CC: Luka Gejak <luka.gejak@linux.dev>, Kalle Valo <kvalo@kernel.org>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH wireless v2] wifi: rtw88: drain rate control work outside
 mutex to avoid deadlock
Thread-Topic: [PATCH wireless v2] wifi: rtw88: drain rate control work outside
 mutex to avoid deadlock
Thread-Index: AQHdl+ZZUc0DDoEJskmzCq6U9iAuRLd0t9pw
Date: Wed, 30 Dec 2026 00:26:09 +0000
Message-ID: <cd00e6be73d442a7933bbca245f4ba45@realtek.com>
References: <20261229224512.22019-1-wang-p23@mails.tsinghua.edu.cn>
In-Reply-To: <20261229224512.22019-1-wang-p23@mails.tsinghua.edu.cn>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Pei Wang <wang-p23@mails.tsinghua.edu.cn> wrote:=20
> rtw_ops_sta_remove() holds rtwdev->mutex while rtw_sta_remove()
> waits for rc_work to finish. The rate control worker takes the same
> mutex before updating the station, so neither can make progress if
> the worker is already waiting for the mutex.
>=20
> Cancel pending work without waiting in rtw_sta_remove(). Check
> si->vif under the mutex in the worker so that a running instance
> skips the update once removal has cleared the pointer. Drain the
> work after unlocking, before returning the station to mac80211.
>=20
> The other caller, rtw_reset_sta_iter(), runs during firmware
> recovery on the same ordered mac80211 workqueue as rc_work. These
> two workers cannot run concurrently, and mac80211 flushes the
> workqueue before reconfiguring the hardware.
>=20
> A static concurrency/deadlock analysis tool flagged this lock-order
> inversion between rtw_ops_sta_remove() and rtw_sta_rc_work(), and we
> manually reviewed drivers/net/wireless/realtek/rtw88/mac80211.c and
> drivers/net/wireless/realtek/rtw88/main.c. The issue has not been
> observed on physical rtw88 hardware in production; it was reproduced
> in a 5-vCPU SMP QEMU VM (CONFIG_PROVE_LOCKING=3Dy) using an out-of-tree
> kernel test module (with a kprobe delay to widen the race window) that
> queues si->rc_work concurrently with rtw_ops_sta_remove(), triggering
> a lockdep circular locking dependency report (&rtwdev->mutex <->
> &si->rc_work) and blocking both tasks. Not tested on physical Realtek
> rtw88 hardware; verified with W=3D1 builds, checkpatch.pl --strict, and
> the same 5-vCPU SMP QEMU concurrent test completing without deadlock
> or lockdep warnings.

To disclose the tool you are using, just mention the tool only in
commit message. Put other part as footer along your changelog.=20
However, you don't point out the exact tool name, I'd just only
leave below during commiting:

Not tested on real hardware.

No need to resend because of this.

>=20
> Fixes: bcafcb959a57 ("wifi: rtw88: use work to update rate to avoid RCU w=
arning")
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>



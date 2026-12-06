Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526919;
	b=FhBFdjOSyNSjncmANIaux+JbcJzxzc8Jfwt+aB0ypUZ2GrgDyKEku1Ahoe9HKuD0NTUY
	 /05Dso2iUa8aMnzvN8E0RIGRloqtq8yHdTuspkTQWCCpq8DzwSfeEITa8wOwNia1mVh2x
	 bcJvFDCS+0IzCLv6gCI9uPD157U6E1WQZnnrlk0DZuv3nyAzVZZz/AlrDrsXoxDHuuLQA
	 qfRtR7n8XddHcaZqHb/KCmejNhrWs5RtGFgTIBI3++dHF8ftBwlr1QBvEr20u1H+2JKaf
	 GMmICiDt4tXO2coY3jOSocPEbhfzZJNEBn3Hc5ygV3b/h9f6koiyLQDVgGMKbNYNIGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526919;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=whJ7WZS1D4ClkTdTfPIDeZjvhrtfzdSNtqtA+nl3hCw=;
	b=FA8kp/j1TblMfhGVonBlYoNgSgSEFmWVxUkkT49UhfEmt4NCKzlKc+876sZbyL62VzIK
	 hUYwaOdscYrXlU9mCYEQFVGc7wy4SEqFh4KlGx3aTJlWZk7grsgFxFhUe9TKnJN582An/
	 OeyxJQ2ELSs4rbiytjYVRbTpGPRBfWDhWRKsldOYkYtRAMKxJEjC3/IXBALFr7gcCdvMF
	 ywMWiwWwApnxU+o0EejcrBZD8bSSc7+Vtv4yI1xvDZbeH+K0KHyibPHJu/ncZVvJ+S0nI
	 j2Z0ZA6ahEHc5mm6iwerwYEPsDyB5tSdZRnU+m+xOLvbnGtCCW4euXrmODdCavMk+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SxxDQOOk;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC52606A31F;
	Sun,  6 Dec 2026 03:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SxxDQOOk
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B63F4LS04055780, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796526904; bh=whJ7WZS1D4ClkTdTfPIDeZjvhrtfzdSNtqtA+nl3hCw=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=SxxDQOOkiavyxy0hSDEyV+NR2PxjMBGnSfdu5Xzjfx+RMPRw00y8qT4c4oKERIRbd
	 UCozTRQbrAtkofDXlUHUpdC6Gj0EoCac53o/2KJrDKBoTURbXTm/rF+NNw6V0wCAiF
	 sc1tpt0r/BG91OgqbJquhs7AJMmAq1bvyEOeRJDUJjOf9oxFPhPW/lmd78VtqwaGaC
	 LzLEzA5/9UY2b8OtIEdLA48JmjgkrqQn/5p5gv9wvP0aVKvr9Sylikl+I07W0iat7T
	 NryB4nWtUmUuIB2rr8zEQ3y1AKqO+TJed7jVX43oaW40d5JlbJwtPHg2a2FbpSMwRQ
	 fdmL656Ts02Dg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B63F4LS04055780
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 11:15:04 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 11:15:05 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 11:15:04 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Sun, 6 Dec 2026 11:15:04 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: Luka Gejak <luka.gejak@linux.dev>, Bitterblue Smith
	<rtl8821cerfe2@gmail.com>, <linux-wireless@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <mehmet.fide@screeningeagle.com>
Subject: Re: [PATCH rtw-next v18 1/3] wifi: rtw88: download the beacon the reserved page was built with
In-Reply-To: <20261204092347.2233531-2-mehmet.fide@gmail.com>
References: <20261204092347.2233531-1-mehmet.fide@gmail.com> <20261204092347.2233531-2-mehmet.fide@gmail.com>
Message-ID: <9515390d-6d85-4ca7-abf2-7fcdb0fb5a4c@RTKEXHMBS05.realtek.com.tw>
Date: Sun, 6 Dec 2026 11:15:04 +0800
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
> rtw_fw_download_rsvd_page() fetches a second beacon from mac80211 for
> the separate beacon download. Each fetch advances the CSA countdown, so
> a count of 2 steps past 1 and mac80211 warns "beacon TX faster than
> countdown". Download the beacon of the page build instead.
> 
> Without a channel switch nothing on the air changes, hence no Fixes tag.
> 
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

3 patch(es) applied to rtw-next branch of rtw.git, thanks.

ac79351dd315 wifi: rtw88: download the beacon the reserved page was built with
689d6290c68c wifi: rtw88: support channel switch in AP mode
1abb6017c484 wifi: rtw88: time the countdown downloads from the TBTT

---
https://github.com/pkshih/rtw.git


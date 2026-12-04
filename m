Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365542;
	b=seZy72AySqpX+3UX5Ye6ru2g8SZc6TW4pdxd633dceGU761ILwObBZvSp4qBIE/lJVMF
	 /YrT+L7b6MdUv90l+HJ7DfY9jWqSMqZKsfIPpUA5b31rA27CTmrNXlblqvwbybEmCX6oN
	 YYolXfKKaLz9a2+S/0lEe/cCy4JaO4h/8XLmvpBvryA42nms5N4ruDzXYo6i3wINTWAnc
	 uWUpAlEcZKtuSi9G6k/ayM1AjX4UN72S1cn8Ornoeag17vVahb3GrihfN4YYNKpgyorhi
	 ivj05smWXh3goIdlWTmQRhTP6CcsQau48ym7MepE09rvMT0MhgzV9G68WvMHUEOUGRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365542;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=RA5CXOSNJtN2RgKlYZQ04RnAw1TFQ2WUnc08EZhgZaY=;
	b=FwW+rCN9QQ3QTNuZfMzxXzhpdk0/1HETlNiqiO44rFavbub62i+hNPishxGLeLM1Os+p
	 rkxHQQcg55MI+yODuysq5q3hwz6I3ZQhnARIaoCLuPx2efWbzR4iFtkH+hr0LjVfv6gjN
	 7hizaejwwhY303ilkuBZ7aytMAQRhjTmL1GQE8RfIIJfVxHDXDvnCftt7MaVXMkt/En1B
	 jc8JxFkDwvRWhi9HFqhgDu43FKRChMPGxvhHwQZsQAmGTuZ2TJpzWEHURpCWZH2ayHPis
	 QrsE0k6bso0r4O4Ne18upOEuSxbbYDwzo1wsoJi9WrJodHNSVRX+4iR1u6o4AfJbqLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ToZ4Yl8u;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D8E606A322;
	Fri,  4 Dec 2026 06:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D8E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ToZ4Yl8u
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B46PboL62582976, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796365537; bh=RA5CXOSNJtN2RgKlYZQ04RnAw1TFQ2WUnc08EZhgZaY=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=ToZ4Yl8u0c7pkJmRGGXemSSSdK245DbA62xoMfIhhEkOnM9P1ihftNbtpf/YSe41B
	 ojE71klRI2uSQ7vq44s1j0EAVjKqkUsEeQVWZGNoKPFnwO5Iv8o7iyQqLWrIWyxXyl
	 zP+1I3ltt3YEUZ/lexxv37Y+tiZubtK3OPP/PkuTm1YXfjW0Lazq/pR44TTg1btMeq
	 KMmuR+wIoiCvmiQuGhaHTCNfdsETk0gAFQGnfPEzgr2xM/1a9VBTg8ZweAS1g1Pq8q
	 8Jr+xPjbwwjdK6JutX1qfrzLE2nnytjmYxv4W8CeU882UskrrTitQ7e/1YEb/9dKCz
	 zOpHX6G+/7lFg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B46PboL62582976
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 14:25:37 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 14:25:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 14:25:37 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 14:25:32 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Julian Braha <julianbraha@gmail.com>, <pkshih@realtek.com>
CC: <linux-kernel@vger.kernel.org>, <linux-wireless@vger.kernel.org>, "Julian
 Braha" <julianbraha@gmail.com>
Subject: Re: [PATCH] rtlwifi: rtlwifi: remove dead halbtc8822bwifionly.c and header
In-Reply-To: <20261203182922.2544575-1-julianbraha@gmail.com>
References: <20261203182922.2544575-1-julianbraha@gmail.com>
Message-ID: <c12a34e0-f695-40a1-bba8-81176ae5c72f@RTKEXHMBS06.realtek.com.tw>
Date: Fri, 4 Dec 2026 14:25:32 +0800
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

Julian Braha <julianbraha@gmail.com> wrote:

> halbtc8822bwifionly.c and header halbtc8822bwifionly.h are completely dead
> code. No Makefile builds the C file and no C file includes the header.
> 
> It seems these two files have never actually been in use, because they
> were originally created by commit 94907e8d135b ("rtlwifi: btcoex: Add
> 8822be btcoex supported files for wifi only") with the intent that the
> r8822be driver in staging/ would use it for antenna control, once the
> driver moved out of staging.
> 
> However, the staging driver (and staging copies of these files) were later
> removed completely in commit ef4a0c317373 ("staging: rtlwifi: delete the
> staging driver") without these two files being removed with it, leaving
> them as lingering dead code.
> 
> Let's remove them.
> 
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

51e4ff5efba0 wifi: rtlwifi: remove dead halbtc8822bwifionly.c and header

---
https://github.com/pkshih/rtw.git


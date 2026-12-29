Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512370;
	b=lEnLmIbiyJg687iXKf1c395l5bVO/T0tDzjsscXS0sj09rkqHcqAJ00wUJsG9LeGwtYR
	 f+yeosHjzjPy8V7dJDgXCPb8h1hwDLB1sWnr5B4XcOrvIKqmis0luc2gsy0raNhKNQXx7
	 gXrhKaFLvbdzVXf+RfDzLH9Ysn2ffsAWDJUPnJLWkFFNlFiJBbfY5cTeUGaYrHB1oc8zM
	 +U9chdcTuOLktjJyeIGUgyx+nv2RHw21H33txRLd4JKbN+VUCp/zR0JDrVDUBffMYkNt1
	 gv2J7EG3ECSN2tLvbr89tRVrZsjhPdiWomhAXYwndrMnR6SKzRcxZNmEqOTvxd+9XvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512370;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=T11hdmE7r4gnD1VPaQXuuV5aFLK8T2hm2YHAPzAvG8w=;
	b=3A2MH1hPtC5QvUD6/Cfa/eJ7SGnULaELKy5wkLTqg9wMk01OckLdaQPwBLoQE8klFN6y
	 ttg9MYwmsXhZrhuLGZN6bZPy4jFcxe8A9ReNCNFcuk287U1DzDN+5IEBKPhLPpdmqPQGz
	 sc+7Vo9KB1ypgv5pD25WzueO7f9BXGRWIbcYmq2d4HBScnDy4I05x/FPRk8mtc8SlnmBI
	 zTDmQyuK2kdTQO+R0bBPWkarv26J4EhXOrN4givL6XVgcYskcv3Z/9SWTbVyJ7Ft0xtET
	 DqOm1VRZOmw7FZTwPwKyI/KJzrx0sE6CbYcd6tfnCAlz4ISbybFFbhPQQ+ULRbNJ04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JgOr6ez4;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882F2606A31F;
	Tue, 29 Dec 2026 02:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JgOr6ez4
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT2jv5tB2923530, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798512358; bh=T11hdmE7r4gnD1VPaQXuuV5aFLK8T2hm2YHAPzAvG8w=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=JgOr6ez4AIsQPmxfRJgjbLD0mVlD6yyAyXHZg6ZjY+yDtdqwY5qh3WggchcGcNd68
	 jxsikJaZS7zMuJ1l3ButisjU8yuMn1o09FSrV7iWA7/tlrsmTU4eaWJiGr9F189E4n
	 T9yITy+/d9bbRArVHoSTFLBrE0FF5q7F7bxIwHvPPiKAqszFi/yZ5Mdr/ojI93kyHS
	 mVPxPl10L1HhuHeFWIznxqAXXOKFIwU137AnVkeP4GjKQluf9MgvRUoihU6di7Gx4z
	 UnfvpDfJKDTc0Dv1KFJxgGOSrkhmoswVmWu91ohV6zXvi5aQaVFoRYdCrNRrlxDRkP
	 q071BA9ZMM9Ww==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT2jv5tB2923530
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 10:45:57 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:45:57 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 10:45:57 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Yi Lu <cod2643377464@163.com>
CC: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>, Cong Wu
	<cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3] wifi: rtlwifi: pci: free TRX ring resources in
 err_free_rings
Thread-Topic: [PATCH v3] wifi: rtlwifi: pci: free TRX ring resources in
 err_free_rings
Thread-Index: AQHdjSQUSLIH8sWncEqnGtm5dFV8DrdzYmHQ
Date: Tue, 29 Dec 2026 02:45:57 +0000
Message-ID: <4a893222d54d4c8ca55159339e22259c@realtek.com>
References: <20261216060921.405-1-cod2643377464@163.com>
In-Reply-To: <20261216060921.405-1-cod2643377464@163.com>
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

Yi Lu <cod2643377464@163.com> wrote:
> From: Yi Lu <amatri@whu.edu.cn>
>=20
> TRX ring initialization can leak coherent DMA buffers and RX SKBs when
> a descriptor ring fails the 0xFF alignment check or when RX ring setup
> fails midway, and err_free_rings returns positive 1 instead of a
> negative error code.
>=20
> Record TX ring allocations before the alignment checks and release
> partially initialized RX and TX rings via _rtl_pci_deinit_trx_ring() on
> error with NULL checks on descriptor rings.
>=20
> Fixes: 0c8173385e54 ("rtl8192ce: Add new driver")
> Fixes: 38506ecefab9 ("rtlwifi: rtl_pci: Start modification for new driver=
s")
> Cc: stable@vger.kernel.org
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>



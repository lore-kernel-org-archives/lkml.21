Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623208;
	b=QeOj238KwY1r1QTl+pA8raKIXKTxq6/J8sLGW+oEIS15g3hdxW02QQLfcPAm7qPLqAav
	 n6R9vJTMM8ZY41txAy768MJpTfMvzXkyqpeoSt7rn6CmoDX7x6na/7xbswQHpoTN1TC64
	 TSCGN3KGVbl1UmBoiSGtwNdRNOxoSgTbirwhhd/mgS5N+bP/uKL5WQuUnH4iZ91AlIJK5
	 lbsCYTKsqMU3AulTw2PRgTACxOA6zBUIknCHTNS2Z3WdF/ZyaGnwrj/YS+FKoBekg4pWt
	 BrnapyrQBwDLllWx0Vh4sl/i/v6u3yv7hXkT0pf16whYn7CGKjO+UXpdSjdn/kqv60g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623208;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
	b=BcuCu0MZBNG4OvLz9JBKR7e5oxSsxvCTFHCkphmMJKJbf24efC2ofM//EhKurGjkDfcJ
	 8AM4C2An7ES8DJeDoCWJN5s5qQjVeX7/JUg6Lyf8x5iW2D4X8OYW5sfph35UMjFrKvZ1d
	 NDelfdC4XHw1tw/9Gt3SM7v9V1Qw/dDq/Jj+CfpRsB5okaR1i5iwJJgXkGMX817TJ3S1b
	 qLljjFyNGDgEwN7C4o16JOfeVpr3CTmOVgZmkSUZ13LVwnn4GuT4ciziwNCHQSp01K6MC
	 HTlWz/H3BuFgaJZqQQ329UPJLAyLiCk8A61jshK81hJ25lO6uo8a9mxGKrzGnMeCccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="UMWh/lJf";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fGOVevhB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9A4606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9A4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UMWh/lJf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fGOVevhB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797623207;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
	b=UMWh/lJfLOW74DHoIwGqcPZTrY5ya1lOIL4/DmOlLx27zO7KGbxMwgEQGikoiOLHw8tEDy
	joXa9An9ZTkiW2T2S0OXR4F476mPWmfH3eVl+B5quEQd4RZPDu/2KZJavaX2uqLoCb9ldV
	QNj43Q2FZoDv4BbEBf70Obq2Oc8n23I=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-300-YgTbNtTMNkW598PC3j_ykA-1; Fri, 18 Dec 2026 19:46:45 +0000
X-MC-Unique: YgTbNtTMNkW598PC3j_ykA-1
X-Mimecast-MFC-AGG-ID: YgTbNtTMNkW598PC3j_ykA_1797623205
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923e8c7d8ebso28266386d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797623205; x=1798228005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
        b=fGOVevhBNF7RQsN2/VcxDgTiwtwV9HRxzAr1W8mNIZA/U7aW1vK3EWfvCsVfDUN8Je
         1VQP6fJsZcNLWBZF9Azek/RnXT2znnh+a9Q2/b6gsaEp0KFWlBFoMPCaYDpKROZ9N4Im
         gygsKTw/fpor/0c5qjsgwg/pREQhjip1UggG1Io9z/oEeRYcNG84oA00hnKhs4RXHQ1Q
         2UKa0lnihJDpiE8KIbjjnpLa0pTL9IqCXIDA3moIEHJ8XVa1d7CVdeZc1v8vJQDDKUkP
         nM07JUD5Pjb4OyZhrixCzR4eOd9mS9nlwMg9UNq11ADg3kq8Kkh7L+F6NXvOmoBFDuyf
         FmRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623205; x=1798228005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
        b=ePi/XOiqIdEOeH1we0bytpF0f61/SdJG0TvmtwhH3qx/ONDNS/yNVYLhRrDO4iPP/C
         giW0E8veu1cR8PXaN63aasF6s+yfbpI6Se0gPAjYAkAc5EhO98TpKqmvhPPxLhGCJsAP
         Wr75f44KjC8FcXeG2FDSQiZMeuzovZIiE/cnWgam+t5UQMzNx/eR0+08XV3tERyG+Tpl
         T4jCFpZGFixQRM/iDcy63xSRIDMJZ5BK0mn5CW3ChKEMtlp1HfgkZ7o7BvR9MNJqHlN9
         sWkr/FzInPMa5xy+wVdRfzGNRZJBI6dIWISX68KDeF6DvdXOYsOZJa2LKdA4A7pnvgyn
         2dMA==
X-Forwarded-Encrypted: i=1; AL+hErFktxfIXjvBtoL7hPn0Bm3YfZ++JyK3m4moE8Apz58XWqBZ7QuWrrVqW743HOnV1QrGwsX5QVdppw/Rcuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpWBbf/Ph2DPyh2SokR7QB/yoGC+4zE3xjmIPUC/ze7atrEAmT
	sQQUhIT4Rs0I5hkQidILWVwsG3XjT5uY2zI6Jk6aRdf0bWjwUSjiq509WIn6HoD+QfyMYLad4eU
	SrY9SOMqoJ27Us6w3PQ/99anlHQIl8za1O+gPKUJkDczqv3+SCjBeHOOgRjigna8KjwnUJ2XYWA
	==
X-Gm-Gg: AZFdTZdLFcyBixX+ZTRtSvF3vi/sg7eZLVgL10dkcVquOvShoFovoy/05UoBzGchumP
	NiznzociXqnQ/X09qzX9uEHVcUVAaUgAQYZM1Y0JeD+kYAxXhx0oiyCtVuXdtB806JtyCWJfZWK
	Hxfm1ROSj1bPiE/pE8TWB3uqNx6Z8Vx6bQTu65flgwAm5Y/D8jVEIfbVh0OuZzuZla+/V9gsV3S
	eGEn/CWI0nEjgAl7z4SnivzT0dyNr1l9W8iMFOIMvZGsbqilCd9vrikZFREUUe1QZ99HiFWmLfp
	whNUM+uiiohK46vg7jdYQ8fVHkZvyaTU4DKZIP5rEdGS98GI1ziMVMIj87eYZbY4nJPmwsIA6dj
	p6JEuPrq11SDfaBEmKMmMDzCUw+Ho2vrHMpeu+lpRoLduclTpki2wXFoMMQMxAVUTkOud58bKOt
	P00NlB/CGvUlo7zm5xYzmv2d8YwicwawyDKqCkxWyiz9pQ0Jecq1ZQXaEXkL3/gJi2Gvf3KSrxA
	FX8pJigGVX7JgvEu2kOAAB59384Ts9l84DEJ3244bhGut3sg2nVXeTsQUvem7c=
X-Received: by 2002:a05:620a:540f:10b0:94c:945c:9a10 with SMTP id af79cd13be357-94f11e05d57mr887591585a.50.1797623204698;
        Fri, 18 Dec 2026 11:46:44 -0800 (PST)
X-Received: by 2002:a05:620a:540f:10b0:94c:945c:9a10 with SMTP id af79cd13be357-94f11e05d57mr887587685a.50.1797623204065;
        Fri, 18 Dec 2026 11:46:44 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244087e2afsm62282886d6.19.2026.12.18.11.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:46:43 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/4] ceph: don't block the monitor dispatch on s_mutex in check_new_map()
Date: Fri, 18 Dec 2026 19:46:41 +0000
Message-Id: <20261218194641.4056932-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
References: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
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

Hi Xiubo,

The -ENOSPC change also disables the next map-driven retry.
send_mds_reconnect() clears NEED_RECONNECT before encoding, and
fail_restore sets was_needed to false on -ENOSPC. That leaves the
session in RESTARTING, but check_new_map() now tests NEED_RECONNECT
instead. If the rank goes active at the same address, we won't retry
even if the payload now fits. Requests can stay on s_waiting.

Please keep NEED_RECONNECT set after that failure and suppress the
periodic retry separately, so a rank state change can still trigger
the reconnect.

Thanks,
Alex

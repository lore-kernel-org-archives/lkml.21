Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841364;
	b=41okCCc6M3kz1lLaIFDsTOYsFqWSplzIe7mUFKDA2t611OD26ks2tikGbN5tmavIRieD
	 Ln9kfCGXMI19kxFOvghTaVbiPRfqnhFoE4RwQzU8j/CikV6RdFrzNjADpiEPw/2ODrNZn
	 jMQgflbVTYGfI9MJ9BspMrKR/SWtElAR/90R+q894yMD7MKAZI8FVuvZOqVNR+zHoSVlU
	 xk+ovvqNEgpWY9+thmrxmuoIKm+ruuDLawwSJHvTWXJ29I4P75rHYJKe5uu1Oiu0Px5vA
	 MpEWHj09IxTI3kGOdLNe4si/BWgf+CjNgt3XhYiNrwtM9hr8FP/oH3MFr6VjIlaMcGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
	b=O+V0EJqEgvESTbXuH0okn6+q+/JVVMpzb1ihc2m9blgLjUwWqxLyQy51+bJ44NJO+vfF
	 pVs3nTtN6kRSrjtIZr9IZXhh3F/v7IbO3O8nmouTUhJkNsm3mNjQwcX+C6COBg6mVHmLx
	 6EkpVLdGLQVlyXgpcHJjt3ZY2rNyOakUcoKMnUZuvm7hjZzBLeaLApwptdWNPn76XzKHw
	 g3xbTVVNGkUtZ5voS9QnIpj/YQ2yyw5VaUfvg9DXRB1y7BI1JipaufjxTiRRGo0/sp9xl
	 BCgwAmYnDQxmpHUXqfuXpzRghwY+kGRmHxyJz2noPRCk0BmOW85snkVQyu+W+boBJYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv5Y7vPo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C07606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C07606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv5Y7vPo
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-4c3bb46aaf0so1341663b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:22:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797841363; cv=none;
        d=google.com; s=arc-20260327;
        b=i2HMS4xVBxNEPo6Unvn/YnICWhBwa/cSBTNSjc6UtELQ4Ch21bGX6fF3Q8MOh8BSBN
         FOIy45dt/OVEAW2hWTtYP5+CbCBiYxXtSY+1Yge/zmKU3F5PT0G/udsk/iqfJq/mGXhB
         GtyKUeFTX56gt/4rygPxdb1m22r52EdOEVHM7ss9/zK6Z2PLTy+ebeu2Yhx3mJxy+JX1
         o0fHTP1fb5JfSPJ7O7SPOOfjBygf1HFCvxgRBjkFwWOChIa+eYjRl3A4z+nrrmOIJ7qp
         hkO0MYqtNiZxQ6PH78dHs13NFmvkXzcKEWs5y/pqtAsG+0Uhwvdu7HPcKSqrCo1Et4Uo
         ZgIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
        fh=rpL7WSdr9MOmo4FGIk5iLZ+6+X3eKKWm7Z8x9mcIG10=;
        b=pPCeIKpSu/+qMp8/5WsGxK/W1PRp9uYXc7AjugGSByYhNxsMFJr5qCJtyimHswjKrr
         5Wjvv7FHDa1YEhKeXrdafPoOq+RAYI2/VbsyYaHZsEaJykXC6FiZIFl4rUkNtdM0AmqX
         Tyu2rJHxYbf3n6fCcewJ7+30ZbEb39pSmWUpJ3JcS7d8KO3CBG7vsd9WjGAcWEgsiKRm
         QFLPpciRZX7SxYsyn6ENqitgKNOY5tvQ3Gp9xAA1COxklqbJ7TkeyLtta1kXnr3iM8BK
         vlzts1LTDo2XYKqTP+AtCABZ2s2VIVmY2ej7lDu4Ik9b+af4QiEvO5Wu64KDDva3dN2M
         lNoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797841363; x=1798446163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
        b=kv5Y7vPoVJHwoEP9D/OMlWRRT24z+Fwg4bUd3y83JeoEQ1p2eSS9sHyvmoWC468uKK
         DmgHonk8sos5Yp5LlPix3Do7sBCXBdwvOWf0hedJjgr3+zY0GVH1rq6VIKW95ZaHYLYW
         gGadlV/I/8DxmI8BW9Jqu4BXU9vST0fHVeM4OU8LSNVIUA8UE3rtWCAkDLTRABMBdNSg
         Nrc7DEF0HyUk+7sS7kXa4RI+ApbG+azBg63hMh+qF9s/c07oxbVd6thSy+jzFle+cu9I
         hSoG0LksZczBA7h2jYeuPdODpzE/T6lVX6U6nNRsA7kBbPHXN+pRrJB64c/vf4XomVMj
         2bnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841363; x=1798446163;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQHX+DTRbfgyMqpnHz8XAlb4lvVMQS+yrYcimb/6sOo=;
        b=T64OSUTJ00I/GblOczaj3oqFMxFHMR59rZ+h2vpHeeLYhCCN3uEpYPtApm2q0ebtso
         8wVJBEGtYHnzvquYJu6HwIoysuhZoOFTW7dSGEf8yidw3HtHcSOZ3htSsNFhXRgTlZIB
         0NZdSLiZrbo7i8cmDlr0rnF1XOKRaGfJULYe91a0CArd2H9jniYaH38KRVG2+Spl521n
         nDDfQ//aXbVlGh9CjbAMrd39unHQ1TTOwG0YAgQdfcCaIaYmgRHS5C0ELlIF8I9wOoF6
         7aQo1pkzFu51vpUOzmAkFTnk+WVV6lU/Y8nP+u2vtuMqltE+lP2eWmA2oZFoSSu0l+S9
         60gw==
X-Forwarded-Encrypted: i=1; AL+hErFgp5qtRPIL0K55cH5gbWOxyB9cZm6h1HLfJKhIdtppn8lWlaCjkCEZdyWoQBZHyoehx9rlbz7SxieifyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFICKh2GWr4GMHkK+m8x1kkSWDuREen7A8HA4mFql+52PlggvKM
	ukoOfCz1fpD+bC1Hv5NoQLCBFz9ECVRkl8YHq4Ry9dEXE9PQ1p0AEuUbLWaoEsrJZNls1lNsAS6
	jReylWEmcQOrBzPz5OaIBduqyTiJzagQ=
X-Gm-Gg: AZFdTZdIHJxdudsnnXdlWcs8A7JBKbBE8bC4S9ZgNlRY76hraaTDqyad4ffcvo7n2hN
	3EGk+tj/P6YYrJJac20nNdBY5vcL8wTqPwFtRC54hy745MwspXG1cj6QD+4AAWstzJeBXw2VyA9
	StD50Pe0drYfTvKYnnCA/+7aqBx/epFEwRDtHxhQkQo1QuB4yCln9a+pgag8aP7LkNYkpIP/O68
	cNtR6ltvCkuZ9LMhdrM3MFllUK6vzj5pWEzwNxPJShSNGf+UB9cszosGzx7xR3a14RoO/24e/ey
	RM02CJdqXRDS894bFv6or7TPnqfRQY7SqZwODovlZ76vBKF5gagEbvm9Oqtma7ROB6uuKc4ZQ+N
	6LvNCHzLXEb9jHmyTHZZCKTX0BsEALDOGNYJ1af9xbXl/Uil6IOhVbkcTkiuRMCP058fiLBWSqa
	HbDdZOv24l5/XJKBWdr3at1kLRHvBBifITp3g063XTx12uMPHPgA==
X-Received: by 2002:a05:6808:3a16:b0:587:ee90:1977 with SMTP id
 5614622812f47-587ee901d39mr1339190b6e.39.1797841363071; Mon, 21 Dec 2026
 00:22:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org> <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
 <179761627632.1326392.17995499648514288394.b4-reply@b4> <CAPPqa9k+wxWtRhxaz-nVcLzVpNX7ZaRFN=24FSTuH2U5sSGNKA@mail.gmail.com>
In-Reply-To: <CAPPqa9k+wxWtRhxaz-nVcLzVpNX7ZaRFN=24FSTuH2U5sSGNKA@mail.gmail.com>
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 19:22:31 +1100
X-Gm-Features: Aa3M54rQ9iipXnaVrty1sw6dK7qoFrfS8vJBbrQUa1_VsySrqGMkxhVCZfAzwK0
Message-ID: <CANOyQmGh=GyP6mVcXMr_VWyeDM62a7X+j8QWYrQYWh9hFAG_uA@mail.gmail.com>
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: samera liu <liusamera@gmail.com>
Cc: damon@lists.linux.dev, david@kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mgorman@suse.de, peterz@infradead.org, 
	SJ Park <sj@kernel.org>, ying.huang@linux.alibaba.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Samera

On Mon, Dec 21, 2026 at 6:51=E2=80=AFPM samera liu <liusamera@gmail.com> wr=
ote:

>   I haven't started on a patch, so please go ahead and send it. Checking
>   cpupid_valid() for top-tier nodes as well sounds right to me.
>
>   Please CC me on the patch.

Sure :)

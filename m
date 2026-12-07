Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681147;
	b=ATlElqPQKQN/Kq3V5KQLeviYyMeqe64F7cvIMRI3iV+Z3n8SeiAc59UgsdrcvubatrGz
	 waGkViRfTmj1lianOe8n1UA9kW2W/YlUWxc37HnqV//ZwswgfYG2DBhTQi8aW+F7kLno6
	 kHdNS9W6V/IaHlJghHw80jO5/aR/kc3Q6qBPXtN52aME81AKSVBTVzpj5+20ovUaGQL+M
	 tYfV0fFeHxjxKclUEPLYOR9WuHkGOhfQXxadjkrMGXYkGd+wun8iLdoZ0YGL3Di0QxB7b
	 xISNzFPncgUpICHxtwjjWce4fBKU5yW1F6XIVBTqXB2opHo6OENlJAMhKbGsePnHOpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
	b=fuRyQ4OOEERHmLUzWYujod4bW0SXHF25jxH/rufh7iT4/1AnjtlQlGY1mV7ZAVsMypvM
	 OpSS81Jyi2SA2wXnSfOpqf6YHgVuMxFw4inZ1p6iw9lzgVGoE6cncyhKSos6AZcMuaWeE
	 kqe4Yx6eSxuK+/DS2BTCEssIciMJl13K42JvEX8tm2xatYz8SuIl2Em32Sdghs8zyBE2G
	 ZvBMg0O8kDHoqlap+nUCAjItJDJ7wIo3SfHQlL30KgIkc5ubtjSyQKzGzcnokdTEUgdO8
	 oswIxuYrlp4ZCa4ppTFsRlD7m2QiXdHYweaxWJc0UoVOIkWuKo4qng9xino+nIpJVvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9895606A685
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9895606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVq8m4077460
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 14:05:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=5L9CVMNWhkc
	W6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=; b=ebCOLfhHCm87IV1THy3eXIlTzzB
	kYFcgafNhp0QI3kLt7fbQt59vHf5X37e8K73b8i6DMgey31KGedO/KsqP9LAqxh1
	FMBNfxEg+1/rLHA+iA7xxu+/pOtYAay6koVwccIK5GYPqzrRKiO/iBHa3qputY10
	eVA+XO/GX7Nfcc4WfHAhuppcO3TVne1RI1K8amHCbNlc3dfdl+6yci5yYFpV3s+J
	m3sMApFf9cSDIg62JB3K2tGKtjvvN9WcLgwP9j1xBqecFMSoFCt+RR/BfqUGSBWf
	kHqiD81bDW5ZP4ux5X6y7kxxIYR7GUabIppT6/1CagTEBlplYXAB+ZU1R6A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd44nhr0f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so403983b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681145; cv=none;
        d=google.com; s=arc-20260327;
        b=hYrN0QXiX6gYYhB0TNNEau1MO6iHRvUGpltnJAQgZMla8N9FJ8i1LhQ0NxdZqjaej+
         YrOABxaeKdDVs2Ir7BJQBYYfjaoMEjPZ5AYhXOCoT3q6z8Lj7i79HxMXHtcntXfRAvq2
         TXoim9Ok36THJGghtjVyvnHNhhMrLRTtmTCFFChNxRlvIRYWDMd5O8/JzBg4v+Y7Is6g
         rGiAVJKb9v5C0L9OSlOHKrpwvsbuonfALpKhNPzrNE7yTRfBIoOf2Anbvvlg49g7HMWg
         8TLIVlTsOrlm4RtEGLkv3EMcOb98g7b3oDN3TLywB77g47yKoERcf1NkEzs9GIuhAyzu
         XiVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        fh=NQag3r8JWxpYsXSkGbifuhynxr8HtVLcaqca23Xr2bA=;
        b=Om7Z7ZPmDxrbXytFcynMp2gW0EMMpH2XnSWooS3yU/t4VoqQaWKulIvV4MRzArPZwZ
         Xg0Gf1HYzkwfdCq7ZnAMjIC/Z2WN1yod+rd4By1LjVsymth/SDzcw5oWnAKUksrRFf0i
         XtTF7llzQhnpO2yEj00BP0XTP6iMkY1YzMNszsa3VsLn96+37gVzm4vqtW4Z+VeZrnud
         cRfQhjBzVNul7z1H8MQfypS7vhk55ay6/h8af7PKIkHMIwUA8CE09r3KYYqClzRvZQXz
         zjeOBVGJKr2nVs3IF0tX9WEL0i6Hhc1vYafm0Rdvokzc/qJ94GaK833EXI7cdntDAgua
         iTOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681145; x=1797285945;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        b=ptfKo74PpkcBnNVo9BrrvCHMFgup+3cyOuaE2QK0wrtU3uBnQDfRDowU5ECh1v4nnv
         YU/pj0P3oWbXfcgdjhUeDYYxYU5ANoICQfNFlvyms9NdJxJz+x7ArnojDTbOq24jXY9o
         5JFPdwsI/HUpN4y+PBIHfz81qoj7uu0yexYL27bsFYWGAxj/zOUM/XQzb8GH9CXJg2Rm
         JiQpKPOHLz9n8g7m2K5/DJWxw5YLvdSvlZj7ijBsgggBelpeejFwerjHQp0vEARKkuaR
         qj4vcGlOVq9D0QzjYHs2wp7O5zhqEOKGItXoTwfVIuCFS2q1aMyAGjPH84cRIr0OPnWC
         08Dw==
X-Forwarded-Encrypted: i=1; AL+hErF0qrx7YjyMKVG5f3EiW+8FQ8oXWbx0Y5IWvuZb+h8F3zpJYznYRpOqdGT1m61DWOue8xedJkc/02w7txU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zHm6lahej+g4yZwvGF5B0g9aGVkSyU+2N/s55ocsAOaUYSflI
	l2DJ0htC5Llu1Z5M7zfQFnMWvG6tmgYfuitEyFGV+EoK45w4oPs/yN3QTvivnEl+uqGUlOGuN+R
	w6KFRmnxYBIpBf/VomSR5R/wadPv0kxixRTFBYGDc8C3HziIZ5gXyLPD9QStDqSTDfzWmWog217
	/YO/ib47P2oQgS7bkObDU90zXe+/ILnBBYxRWb5ww=
X-Gm-Gg: AZFdTZc5qic8UhUGUvKeQKt7Zw6iGG1zxae2EUTWEi6EQYb6/PXC6nf2X88X6QOBS6O
	R1er7/UN/BWQ6O9QCREoadlB61MI5aYtWXl/MikJKk3r7+t9eTgGalPuqxUlPxSQ+7LcmMWzbR6
	SQ93rWzBhjJ9h8JO0CMMuB/1wvhS6v5pjPnH+BKAuhNrtDyzvhXV4eqIbwYLXlWvDc1tiAWuQPP
	9+BNocrLXTUkb5cpr1bhJQ7yEaQSMLgBsOBmbNjKKTsQViSPdE=
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id d2e1a72fcca58-8e39c2839a8mr458880b3a.21.1796681144605;
        Mon, 07 Dec 2026 14:05:44 -0800 (PST)
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id
 d2e1a72fcca58-8e39c2839a8mr458858b3a.21.1796681144172; Mon, 07 Dec 2026
 14:05:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-6-toddfreed@meta.com>
 <875wxjipfb.fsf@all.your.base.are.belong.to.us> <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
In-Reply-To: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:05:32 -0800
X-Gm-Features: Aa3M54qjNSBjwYrDrToexW7uTg1Ql2cdfpmk-p3gxFdK-tkj5iECmeOMTxb7P78
Message-ID: <CADh2yMw6tQq2F8etkCkA=N7zk-mq3tNf3=U1=unpKMtrC9WmXw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: WjglQ--uNN8ws7a-CHlJxNu0hQVdQWdF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfXyEjsvYMIlH2Q
 Xs6/wil8yeDo3uWdjOFdvCi0oTSI4Q9PiuZYCqflcQtu/P1WwHtejiRszdnHrOEdQXyZW8ec0XM
 kr/szKdBLhaUKToTr4nxKS5PavVZGcdeeXc7DmAndPUH/x6i0OBbYIlEUU37B/UgURD4rAZm1SG
 zPBTtzxK7pZWEaXBkujGvJBZlJEvCeHTvRKgeLd4vEuYad7xZev4cgJozi3hnO6ZD0aESGJ0ntj
 0n9sHMzVewVt5/Vpr7IyaLHzzmwROBwqGHbikw6gM/dtPQ8E0txFBVwhm39IF/E9IOTv+vG4P//
 cfPlXdQ9jhFOCWgXQtu/BOfKh64td48OPiSHSVIyDQbM33eZ9lTMV+JMwh5e/y+TE6BG+E/fCK3
 GyNf9iHXF/dO+JRfW6kTJrXpIRXrd5nVRGEIpWx20ht8U3KctgkikVuky6xuFbKidJ7zcq+AKJ1
 xbwtOHYWqGLu5otRGxA==
X-Proofpoint-ORIG-GUID: WjglQ--uNN8ws7a-CHlJxNu0hQVdQWdF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX6WIbgaJaM7p4
 /JmlVdjzDmLu2EYLuh7Rl4NkKFFDOb4raNGYYgSkYXEDplpSeEoLzcDqMvRwB8F6REXLTK/y2VZ
 gOz+mM75Xkn+ycxNwKwaCEpsspoR5wM=
X-Authority-Analysis: v=2.4 cv=WJzqzXsR c=1 sm=1 tr=0 ts=6b172db9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=Yz_4nxPbKrU9WxbhdRwA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> I suppose we could add another bit, psp_decrypted, so that kTLS
> does not need to look at the dst on these paths. What do you
> think?

I decided to go ahead with this. In addition to keeping the psp metadata-dst
check out of the ktls path, it also simplifies the "once marked decrypted, make
sure the packet goes via tx on the psp device's netdev" checks.

The bit is skb->psp_md

-Todd

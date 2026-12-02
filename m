Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236363;
	b=FXMXxJ1IszEGFF3N21SXtRaVOoGoWT5iLtIYvI5Nhe/wDkJ4ziJPkYWEuP22cqrM0lCS
	 8fj03JazMk6pKVpHF1qzSy4XFzSfS0Zh35w030IPtQRdaBWi9AeyMS4uSF1NnY8opfLR+
	 vhbVU+CKGp7ZV2dMlkHbOZ5dCYLMD1NYB2MP5mLh0ZlEibOW97UW85XY9azK+1xhPM8JE
	 lz9rOLec/0Gdmmc9U1BUARoJKn9NWqjnU5CiumOq2Ve3WQUK0VFZ0GoXIm7tZ/xAuS4AB
	 bIotvDFrQxlUSn1Axh272WlmUdKrmeKbF2Ken42XktJ6lqiw/pUOAaPJZcrCbUU99XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=3m6THyJRLcUa/j449nps/Q2LwKGCqjXdkT27RyugEAs=;
	b=WkJ1eTcMBfrEsoYUy7CsGXVz42gzr9N1lsGsuYpH+tAO7jdOqHyGecpHh0W50nlZQLNc
	 AHBmfY5p7/qc8M5VxjTEuJ46cPFlKBxyodJheTUOy2EvfdDoNZxKFdbX9EB6m0aQ8Fmis
	 D/9Rr3gnAnvJmFHLwrf7ughvI7Z3sLPD6KUnLYfupw95UWz5ma47xIDSo33inFT2SjGwy
	 g45QPJaHE1kC9+wU0jGXiuKJ/G6RSEFbBEHWVmL8AbD/1cc9UWjHaaMd855bRjrMf8+lB
	 ChPrJt1eWhcHqqjyvtVI7ZZQkok1fMSjFp+Al3nb5Y2bxTbO4WQcub8eAAvLlE2taCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEl19HjL;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F83E606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F83E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEl19HjL
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1275bdso3573284eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796236361; x=1796841161; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3m6THyJRLcUa/j449nps/Q2LwKGCqjXdkT27RyugEAs=;
        b=uEl19HjLJiJl1CZTGesnZyC47dImcyR7bqXrFNzZx6fS1vcvsWe3BktXjw6yamwVn3
         nOmTzDQRsrQzCWkArWs7ZO5u1fgjK7CtcASWQiyhqAbsf1ubY8dl19NORt/OGWjALDfW
         Urfrew8zJXr5nylmgwFMDEqRsn7pgmiGy9W4K6d+zrBauxM+xli7pRjlXZIQHMkeLDwL
         bhZPkvpTu0Ho2tjnvxxnQXWUe/IVMP3wwiuII46nEr2hSdfQhsiYacWUrNL5rFn4np3Z
         nZ5oplm2eJ0Yv8df813zBWgKHpQBJO8BC2pirH51HunYnb9ZGZvyRUwr8iiWi6aGFlYN
         KnYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236361; x=1796841161;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3m6THyJRLcUa/j449nps/Q2LwKGCqjXdkT27RyugEAs=;
        b=gVbuR+uPhFMevJ7bFkz5VhuOedb/+M/5XaWYHnafaRqsr85q+diDrVv96dT7mBIpoC
         mTRRqg4Pl83avPX/LFj35aFPQUGpsdZwg+pDTykgDqXH5MEHmuYt5GI0E30zNxsgG3fh
         XHvQIH0JXWx6Hj2mHcUDeeEZ1iZuWiDs//mCAjODbQpQykHcfW3vTtMTNzpsZICTkdXA
         9q3b6OG5N3b6MfxH0YRoUbZ/6+QKX4z8ixwEJDbVWiFNGZbgHiSykzr8N3OT2OiWoh1L
         tUGj2iWRzuEmBStuKT5lr7f5IIu8TnFjlThVtmrdBRi5B+2pfRcAA4Z7vVeXPr+BedTT
         8H4w==
X-Forwarded-Encrypted: i=1; AL+hErHRq4rcH3i8zQhKJMIDXzyzLD8BKJpFWx+8rlyfA3zb7zw1+M6rZophq79z3yVudIcqfZ8eLEeEO8AP3hE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eQ3yLz0YBAH1squcIsAVdFI+BhCYFytw3dh16AA0DM/nROg5Y
	msiqIQnGdb8qFQuDz7A1AM7m+VufYX3Y41G0+niQMWuFKf3KRavVHnnz012EoK2nLwQ=
X-Gm-Gg: AZFdTZcLzVdM5S5opc7FumGGUM1AjrJ1BHpTA5LTi1vv9KZb7P9+lynx4Ufsl8TVRVs
	cpMoobgrTzmfbUuTVUSZQjOe5L5k+qGQlOAcJj6HnnYjYNhHZ7AQZWk8J216gzKxPaV4VZkMIDO
	r3NKPfcVg/ysqeZw9R5xffyIQ2wL4rtr34aYVVtmKotYyTuGeqJJPEyv/7MfgIHipoCEH83B8rL
	xpnbwLtrv5l1StMyTriX1qHDPJzIh1d6fFJLiNiWoT6lVtVdZDa010DVl6l4edjzmxqH8GnTnn0
	K5/t0J/TOOWLK6uhhaopCqf4FuqtF6HlNQ4u8H/GTkyurNtenNm5N82rYJ8JawxoKa7PXqZeGDW
	k1dXVJWVrDLYTnUVH052DQphqriamkDCuOl0pJuy8SHSZJKchnN9va9HQz+LyNkbqdrMP6W8vcr
	F4KTdtZmvbAR9sqOuqhuEIMITGW8fCPCbsLUbclOvJYBnlBwKUc3r/KUxOncmz9wjURV+q13ftj
	ch6I3x5JrRCcE9c+5VQaFnsBWm8qSgCVMm4Cp9keASKdPH9Fyckowca5ZCcjKBFC1jxBnAhY5b1
	o3v+DfIVWqAVBPcHjdEk/g==
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr31143557eec.4.1796236361030;
        Wed, 02 Dec 2026 10:32:41 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6c::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm126643630eec.6.2026.12.02.10.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:32:40 -0800 (PST)
Date: Wed, 2 Dec 2026 10:32:37 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, edumazet@kernel.org, 
	shuah@kernel.org, sdf@fomichev.me, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v2 0/4] selftests: replace iperf with kperf and
 add RR
Message-ID: <axBjnrzbdiNAjumX@devvm16445.scu0.facebook.com>
References: <20261130174609.314114-1-sdf.kernel@gmail.com>
 <87bj75zanl.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87bj75zanl.fsf@all.your.base.are.belong.to.us>

On 12/01, Björn Töpel wrote:
> Stanislav Fomichev <sdf.kernel@gmail.com> writes:
> 
> > From: Stanislav Fomichev <sdf@fomichev.me>
> >
> > Recently added iperf throughput runs (918696-924166) have not been stable:
> >
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}
> 
> 
> Nice getting RR stats in! Curious; the kperf copy runs, are they as
> stable as the devmem runs now?
> 
> For the series:
> Reviewed-by: Björn Töpel <bjorn@kernel.org>

Thanks for the review! For the last 3 runs (936648 936169 935688),
the copy runs look more stable:

# # ktap-metric-json: {"goal":"higher","name":"throughput","value":83.663}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":84.432}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":83.966}

Zerocopy not so much:
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":66.633}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":66.293}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":78.66}

And zerocopy being slower than the copy is something that needs to
be fixed anyway. Zerocopy needs a kernel fix
(https://github.com/facebookexperimental/kperf/pull/46) and a host
setup (which I'm gonna follow up separately).

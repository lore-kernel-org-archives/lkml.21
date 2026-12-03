Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291072;
	b=Fnle5Ke+KmwI8B3yo/aRTUmBW+ye3583cHUMATlxRCspQmpaMs+HCwFFTz7iZm8D6yii
	 8hwzEPRijMfv+tTHl1lBGtI6L8O/XrOoa4wFAOzmPlrRxxSXvCrvc+e41GMsInazUiu+r
	 BQpn8pFZRgSi632N/dtEGrnbAEl0+fiKiUFY2/21PXk3CDwBcWBUdMWF6mF8MUwtasi34
	 jWQNI7onoG9tT7Z5S+AG+5SsvEU524yi+ctyGgOsy4d/OkZbxEIuZrksQRth1zZLfGud9
	 dCye1/J/45C8fY5W3zUQ+azDGD/vpY47dO5mxSj0qnqUVMp6L+ruyJEDnECE7ttXjPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=;
	b=2Z2I0o6ezgtmXfRNdFCa7typB7GMYVU/KmxgMBHZJpwuMPno02E649/9e4XOrfQe+yti
	 4IGWlRceDM+6kWEUafHf4Hw5bUMOMFkIfGivWRJSrQSE2G69iAiuGRdrFDwJ3OwKZhCS4
	 Ms3wPjYlpJ9izg67NSKLCfYgzUunK3f8pakJkWPkPAcfCrvaks69NX267czM0LByLNr1Q
	 9CK05ffdcpwb/9sFh8KmdgGbyy2MwyRW8dX855eV6SVW2qdiK5OU+RWDmOXxtG3SMvOKQ
	 x86H0I4bo2bpyklZm2rV2feSxZLbAEiiJi8XvoET2aRJm+dtA1Yy5Qqdl6TC9dbIiRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pHhbawU0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QJ/qG5jX";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44CA606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44CA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pHhbawU0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ/qG5jX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jvLI2205463
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 09:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=; b=pHhbawU0OaPymZV6
	pvc+iOoJhxcsAM34JC1AHqLmbO4G18wLgy+ZwiCtpHWTPnDh40EKVTnqaU2yBSp5
	M2ogOCtkmduaCEXMbbQHBBbmDudy15E4LpjyZwkPbLHZPASqKA8bYNehjtTDUDw3
	tfnSdsf1dHma4uidS5AKLFVziUGk30Vob0exkpfO7pWHCRWk3q+xlLk46zLH8x2M
	vtU08ZEkwIftad3ZaexSrlNIUT0waA2hSwbnZ7O7cbHfIKXfOwz+oxQ+/Puz3xyM
	cPS+EqTFYo5z95pbfXz99fZClbO7jsNYmvbumVuGt+5OYycjnRsOF3+D63NLj8Uo
	MF2B+A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g92ev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:44:30 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a59717b0c0so9680146b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796291070; x=1796895870; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=;
        b=QJ/qG5jXqzRJUw5SQU5+gk8Zr8Deu9KfX3qYUn8xn5dbcuMAPNmHmJ5sl7LGXCbcTI
         xwcneJagBBLE6Q2O++gXCTzZjCxTBVig1alh3SBJo7qCh/vAPszwqzrnXFouYF1lFoIj
         GXFFAARMfmcVvTZwMRXxFE6YhD3N6XCLHJfj4Yymsa1ffdKQtl8gMnr86js4ALWnJzYt
         aWWwCF7BWZFg7gf+G+RAbtr4QV2OoKdeq4JnLf6wFGqbDPFbOqBeW2PPDVarOo9OjaBz
         3BST2xVoUzlLOIIRSwoEDwPB/rw2w5fWdBsUtni+q/V7jtHO26cTHqX6KMNxodItNhmh
         rn4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291070; x=1796895870;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=;
        b=Lf14pz/b2xeZf9402aVIefMMcDsYIE/Pdyu8hcpgFJ9VbG7J3a0N5PkpxK/RSmC2Vq
         6lG9hB6KfveM8oXVePALRvxzlP+K0jy++uqxwz3y2wdIJprUGzShMOnA0dleYnQ8KWH5
         6v/pxns/Al8fZGDgvvR1YhsLaitexOguXoDq4uug+VIHnbBbyOS8Wu1wkMWBWstlH/Ry
         l5EcgfbF/UC+/iCSXBww/MDd3QCHzb0VQUnVctu9g0644I0uqa3A6ERNzup7q6lUgWez
         nK+e4SgpGw5Zw+e3I1LgK81GnABK34MB6RCeMakN153ffeToC2HXuvG/vaa69Go64db4
         xcYg==
X-Forwarded-Encrypted: i=1; AL+hErFnLMZV+KOEErpo7N9uH5JyK6+8OyW9CY6qHZogQmha5ea2gh0AjJRp4tzB3KlkedsO04DHe8Vh8/fi2aw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dLFsseRvQI6Xo1kr0vC9KiQL8U+n9Gdh2ZfrFseslq24VfBXO
	lk3cowKbwMd6aWuPbl+dwjOmm7SSI4/yCzOxcM+cFUTXgHdX54/PVoaTnaTi+5aCUw+sRgGa3Ej
	tvjXBvahHRIw303J6NqJEtKLpXFK74p3SUwJJvUewF0ma7WN5MOq3NBKUpctSbFctr4o=
X-Gm-Gg: AZFdTZdtZbWz7xLgGyyVjY5Qw0FKF34hVcWqP+45PVfQreCpn5LrL3n+8KT2tf98SMf
	Mle3U6hbnkmsMi1vxkVeZQzLvqncjGWnkQOO9UwkdypNPtkFw96WKk+Ai0/ZmdbF82skeM5YFbJ
	tA5Rdk6DW25Dcj3EVZzABVi3ymVjUsIK6ZlmWo6NKpAvuMG/oS+grU509KfOLUd/t6z2wFBdAot
	aoXrrkl2eJ9fHoAPfpB5aBcpARV40fUpCgW29L/VoSYkGHQdoVnofnfM2Z07/uKbcVW2ZqodnQk
	SAZxZnONHCb9X3EPNXiLZZ3dK7Cq9L17Wh/5W14XN+svucEQxqXeaaRvenIajH9sqdcMOuZJ2FA
	49O3oFGKyXVD3JUBulu5qESKI5hJVzw20YXaG8o4tjUjd7Y7MRcf9pXrfo4IiqeeVCjnKDG0On9
	XmmHMkKqAJX0TOMGn0a1gfDR0M36X4AgB4N6Oy6/thsy8cJp1g6/9M6RGFXlN4dA==
X-Received: by 2002:a05:6300:48:b0:3dd:a195:dd5d with SMTP id adf61e73a8af0-4014ed36da8mr49481412637.63.1796291070037;
        Thu, 03 Dec 2026 01:44:30 -0800 (PST)
X-Received: by 2002:a05:6300:48:b0:3dd:a195:dd5d with SMTP id adf61e73a8af0-4014ed36da8mr49481383637.63.1796291069541;
        Thu, 03 Dec 2026 01:44:29 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfa0sm23148884b3a.48.2026.12.03.01.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:44:29 -0800 (PST)
Date: Thu, 3 Dec 2026 15:14:23 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Jie Zhan <zhanjie9@hisilicon.com>,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        linux-pm@vger.kernel.org,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        Oleg Keri <okerixx@gmail.com>, Pierre Gondois <pierre.gondois@arm.com>
Subject: Re: [PATCH v3 2/2] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <axE598OjK7S4C3r-@hu-anancv-blr.qualcomm.com>
References: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com>
 <20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com>
 <auhMD2-5FD4BqImG@vireshk-B250M-D3H>
 <avRiWsxCEAuBouBZ@hu-anancv-blr.qualcomm.com>
 <avwtsmp7Mqacbbtl@vireshk-B250M-D3H>
 <av2aFWw3kh11U68A@hu-anancv-blr.qualcomm.com>
 <av5_zDI4bg28H_6e@vireshk-B250M-D3H>
 <6d6a84bf-29bd-47c7-9243-ab0b9e2d7f32@arm.com>
 <awQT59OrWPyMzxtc@hu-anancv-blr.qualcomm.com>
 <e78bdcde-9a06-47b9-afd7-e03ee10b395a@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e78bdcde-9a06-47b9-afd7-e03ee10b395a@arm.com>
X-Proofpoint-ORIG-GUID: eKiMW_6RLsV1xMw0fxua5Kg5AGwSq-Yp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXyGySTmGq2fN+
 T/+D1MjStDAina31jCYdgcW98NrrS7eDYqp9jKMEMQRV7yBusbjaP9sLa61gnHDn+HdyxagJ/7Z
 BTASlwlThhuBFTF8TQoNRjlXyKJyZ9WGvMUvS9oOn2X6UXZVT+0WlxELaEfJsllIOEkwvTkrgVB
 CmEY/NQShaq8hFg64CPZRObQwdlKFo5ez1O+YjrwAd7ShJJavauCC+u5j5J9k8zoHwzMolNQW+8
 3c0/S4pZE3QV7/11qxU9sz+ogInb6PTfyxbkRst6O+KoKWKlt+82ToE3E/kZex1MzWUgpeKq8kK
 nKynThqfoesHuSlDX+c2hq5qvtdka5qNBchmbFnOV43Qie8r60Zl6Y1oxLAzBWODm9Ylp+KFUPT
 O0PDr0iwqMzrDiF8FFpZvXGE4ex1kgH2wLx7ze1RrXlnRprcxmaqOW6uEZVBQ2l6UHjgRkYT3KY
 RblfzDIG9okR7/fKMxg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfX0qLFJRj45cZf
 PztzbjD8KVc3vRt92+Zf7jHzkjr3WJKdOKMt+3bwKR41m0RzkAv7UaFahRjzxaqmwt8anXaX6ul
 39S9C2LzeNrTZg0c3ugc8fJFxBE3XR4=
X-Proofpoint-GUID: eKiMW_6RLsV1xMw0fxua5Kg5AGwSq-Yp
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b1139fe cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=YeO3FH16Vq74731-bJ0A:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030038

On Mon, Nov 23, 2026 at 05:31:56PM +0100, Pierre Gondois wrote:
[snip]
> > > B. The new CPPC spec [1]
> > > The nominal freq. will be writeable in the future, so some additional
> > > synchronization will be required.
> > > 
> > > ------------
> > > This patchset adds a cpuinfomax_base_freq field. Maybe we should also
> > > add a cpuinfo.max_boost_freq field to make it clearer when someone
> > > wants to get the max hardware freq. If we find a way to know when
> > > cpuinfo.max_boost_freq is a synthetic value, this would allow to
> > > solve [A].
> > The idea was exactly this when I went this route of calculating these
> > values separately. The previous revision was doing precisely this,
> > by adding a cpuinfo.max_table_freq field (fun fact, the initial name I
> > has was max_boost_freq itself, which I later changed to max_table_freq
> > because not everything is always boost capable :p). But the general
> > consensus was that, including the reviews from Rafael, we don't need a
> > new field added to track this value. And even for the max_base_freq
> > field the current revision is using, the general opinion seems to be
> > that we don't necessarily need such a field. Now, I am personally of the
> > opinion that adding these two fields (and calculating and storing them
> > once as you already mentioned) will make the calculations infinitely
> > simpler. What route should we really go?
> 
> I also agree, but also Rafael pointed out that this could work without
> new fields [1]. Maybe there will be new elements in this thread
> and the direction will change (or not).

What do you think, Rafael? Should we stick with not adding any new fields,
or does it make more sense to add them in light of the new discussions?

> [1] https://lore.kernel.org/all/CAJZ5v0i_QYa-LcrK1U1VZjZZiJ3d-9hPbMdBbaGoqMds0BAU6w@mail.gmail.com/
> 
> > 
> > > The new CPPC nominal freq. should always be lower than the initial
> > > ospm_nominal_freq field [1]. So an additional (struct freq_qos_request)
> > > for the nominal (i.e. max_base_freq) frequency might be nice to have
> > > aswell.
> > That sounds like a good enhancement, but I'd prefer to work on that later
> > once the current issues are solved, these are bugs causing some decent
> > damage afterall. But LMK if having that also is quite important at this
> > point.
> > 
> > > ------------
> > > Short summary:
> > > The patchset should fix the bugs, but IMO it is still not really clear
> > > which max freq. is stored cpuinfo.max_freq.
> > > I think we would benefit from also:
> > > - adding a cpuinfo.max_boost_freq
> > > - adding a (struct freq_qos_request) for the nominal freq.
> > > - use cpuinfo.max_[base|boost]_freq wherever needed, to simplify
> > >    the .set_boost() callbacks for instance.
> > > 
> > > but this might be out of scope if the goal is just to fix the bugs.
> > Thanks a lot for being detailed, Pierre. The direction I have taken for
> > this series is exactly this, sans the additional qos request for the max
> > base freq. As you have pointed out, the current goal is to get at least
> > the bugs fixed. So having the maintainers make a call on what is the
> > direction we want to take in general will be a lot of help. What do you
> > all think, Viresh, Rafael, and Pierre?

Best,
Ananthu

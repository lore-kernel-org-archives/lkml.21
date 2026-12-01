Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155211;
	b=jYSuOFe25PUREuC1vhvl4kEX6NZFN+14XhifHo8Ml9eSC8E/kzqZTzSrVFUFkmN3ci7g
	 SjLNIGa1o45eUVfJWN7zC04R31exsulieexjrW8Nm05OjXYWVnarbTmKnX4quYOgYI4pd
	 NdtfXsV43wYVCn81LMHNzBHc/440xr3CGSykTW5Uwo0gJ4py2lbUrPw1W3gdjmWnWRfSb
	 bEpoH53rF+zkroJOJU2s5ifCkAwxoRxIrwKnG/l+BUeQyV/ZkpOFu+N+b4teeE8eOgKxv
	 srppwDWOg1+WhTMuCDDqwh1bvXzf46s9SATTwvpt6kXL7wZPgeigq/s2SBkxOpYn2+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
	b=ClTgU2nk6j7xNDGUIwtr+0yoWg5CGk41mLi1GLcqxUa+BKiLq4fJawKLkahcNSawxbDP
	 SzgPC/kutSX1tXad6CzBw+QZjQi8hjGRUSyoAyRMc7q7fPhDAzdv/a9Kvz95gJqw7lFNk
	 Fsgz/dmFAmGOfJLe0klyE/eTFA7RzSVxYWz5JAnXUPHIDK7hQjpnpY0IDyYcP2i+ftnCR
	 9zmQ3CQSyX+z0OPlFMy9ELjPWkbMGJjvFXEk7vJGMU6i/Wo3NatFjqusylp+vz616kvpR
	 xf6zwSiYDB36hmXFqurfFNR7QfmtzXVYFm6PvuTrYO2522VdjsTbf7LyLOyOavgCvpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=columbia.edu;
	spf=pass smtp.mailfrom=columbia.edu;
	dkim=pass header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=pps01 header.b=hU2aCm62;
	dkim=pass header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=lionmail header.b=S6ot2tYh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.74
Received: from mx0a-00364e01.pphosted.com (mx0a-00364e01.pphosted.com [148.163.135.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709E1606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 709E1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=columbia.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=columbia.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=pps01 header.b=hU2aCm62;
	dkim=pass (2048-bit key) header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=lionmail header.b=S6ot2tYh
Received: from pps.filterd (m0167071.ppops.net [127.0.0.1])
	by mx0a-00364e01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JXip72889633
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:00:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=columbia.edu; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps01; bh=iwRi
	upEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=; b=hU2aCm62SPJPW5+u8Ylo
	JrVL1zDikI1I0ea2JvASoCWk6hYG0Anl4UOGo98MvvJMvPL3LiOvrOKnYl7QNPdn
	wdlHZsDCiuZUJJCCOjiqQRxBkBrtUZ5CWsb5F5H2yDOVyyfpzVaB4yX6uSTp/8b/
	qwCtGrhNjcd0pdV+n4vZNw1c+/xA8vmNQHI7vC9z6/KPz2Bu93Frzpqlo+y1oNAZ
	XrCm14X/gAA0jf/8eqwW/RHcn9eFDHrcZLvDRzUhyDp6dwbUoJbEz7TSLKL/Cee9
	Meb8fKry2TglYYffxprxk3WyQzETbHX2IIuk+62gKhEqeaw8fKwPhPRMI/NWL+7h
	7g==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-00364e01.pphosted.com (PPS) with ESMTPS id 4ja41m8hq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:00:04 -0500 (EST)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-83edc5c5ae9so10996074a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:00:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155203; cv=none;
        d=google.com; s=arc-20260327;
        b=V0EVXGy6cT8h54bi3zSRTGEwUW/us6kwU/s08L85/w2NlUHmsBdRkWjMnKSjJxWSRN
         9aL1CoRFw6F+xowh7frstLskkqvBXrUz2qSZ6lAHvABmaQ+g53oXD2dw91/kb/g/DZzP
         XkoCHbi5fmAciokTy8CAGjHkztVJ1pUpQxNI889JqgN86+wCEtKh1ADsjyy7aRJUfNt4
         k8Esk/DAMffbSI46TrqqGkKEiY6bBqw785qHlqqu+5zmbhoiBmOMBoZ+7sqTasMDNuX5
         YV+EkkRyi88jlSRlWa+HLFwFUjrBWG4sO/3cXkmhlLpKmSLlpMJlCM2j3E6Y8EB8S09W
         uyWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
        fh=PXC0k1Cfdz9C3ppduZ+SsGOt4Y5PYRCc6qqs8FaNNe8=;
        b=nWWudmUs9/VFDNN7xeHAMh12X8Js7YsBiR4B4ipSDtnxwVnYMS6HOBEmG4IDIVdbkV
         My3LRNeKLCxIY8ufIvsK9aC6vnGD83wx8TWlBvrgL5xUE88XJrQdMxf9hNf5s9Dgi4cm
         RbDYzD/9V38nta6VZRIJErefbYnQErAftSiM7UI8dPMVYveiD0XVmBNBS4bWnCuUKtaD
         YP68BtYNzDEUhK7Mk/VlIOCOtMB+RuEuypOAKhok2iaG4BiQSy1K+kor9m25Cwfg7fQr
         te6mjT6u2QJY9A4xJ+RcVO6Vp589BOfbk1p1fkecZKeoR1wP9r+O9cphipUpdcbyRGKx
         78yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=columbia.edu; s=lionmail; t=1796155203; x=1796760003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
        b=S6ot2tYh0e3nCyi9WcmKtfD9pXwBF7xUOjGQ+pcPKvkrZDROxllEMGT9QjIs/p7A8f
         PLVIqVrL661PNfuI1heguAcw0q4NAvhh4Qw/JhTtKTpGxckmyRGKZoya7cKVgipNjky/
         WNicS6IxwKBEy9zvQRLzz4E8QJq9xT1DIi4lzRSofXvtZY+1GZQlnHo+BjjALpeLUHml
         ez+v+K9N38V/LaBHtODHaTswSIM4tCBiabQASaOoo4/knbYsa80n/PZsuBZZ1UPUBOcG
         NpbU+p8kNkJr63T+cDKQwoWslHc+Wfp7nuCyvtvQUF/BpJReNydTgPoO/4/7hWpekdtF
         Ac8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155203; x=1796760003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
        b=0TmhcMrLXtYFUEGxrDmN/Y0NiqqrCwrnsCa7n7l70YuCkANv/jlEkLQaSLtT4adZDk
         V07tgVfhW3AHTADhK80SG4Uyw55oSxNy/i48RO6TcIrt52zqQp3VS9iChFX8y2NmCtGW
         /ZTFuIUvbTpllrInElCiWL7r/WzJJ1rU17uej6EtClC95KY42RUjG2lULoO1ZjrJyGO2
         AXKTDYVoj9T3O5K5pz/EVNqDua9b+VcSjP9L5aSao+7rFsgD4ReePdq8GKEdlLF6f61X
         JWMTbJwxUKGHtoBL42DKHPgiBGYThAOXZ18HQEbx51MVuonS7t2sTWwZtkipkQ2dprsy
         Okaw==
X-Forwarded-Encrypted: i=1; AL+hErGvAf5fB/XlTRdP0GbxfXj2TK90UQfxSECSX0Iljef5BlOrqaP+013g7RZDb0mC2cm8Q2mG32SxMSwS9wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8k+F5nfjAgTzG6zFn5EelNTgC6PrZ2e1hg3WySByjBM1H2cTwy
	7GPiiXDKDHVBMc6mgmYE0F/8uhgbpgm4NpziNqrDTkIyXyUHLUoVR3xocokyQjhaxk0nOK34D0K
	o2aP4832DalxMp3w3h/Vl47KNS3TRbk363NJfIQ64cvh9oxXNX+Op/bdBiHfPrgyRgy8TRVAcYr
	8zy6pJclZiDOPtxl4z3e2n91mYkUpe6n+hmET3
X-Gm-Gg: AZFdTZdn3+bf96l+AJLQQSlOqFQbrdix5qtrQNkdnso3qGUS/yedFthEtl8JQHSn4YH
	wqk278tjJ8nhpIQl/y2MwCdViyK2LymlmEjoWQ8I7byTKvFEiqwI5JZiIuQ+8tkIRsZ6bBBIID5
	Z+Pf3cXnVRl1Ll2Uu/rg0QW75BPdOmkqBc3U9dTRrIZh7YCK81hfstdXt3ijKtBeIQ6pWyEqY4D
	xikBkZ1+vkUuSBWQ/cMQJFJhYRB8vqzB6FUk0XeXCim9RY7V1Uzp6h2e21KL/5pywDTl6u9dSfg
	gz+hB7kgxRBpXcKmcHe0N780cqFz4NWr5DJfZLvY/tXvECCVnHSGMZfTpis=
X-Received: by 2002:a05:6808:f13:b0:567:f784:f939 with SMTP id 5614622812f47-57a0bb54177mr33770352b6e.51.1796155203499;
        Tue, 01 Dec 2026 12:00:03 -0800 (PST)
X-Received: by 2002:a05:6808:f13:b0:567:f784:f939 with SMTP id
 5614622812f47-57a0bb54177mr33770333b6e.51.1796155203145; Tue, 01 Dec 2026
 12:00:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103-blk-mq-del-quiesce-lock-v1-1-04aa29a481f6@columbia.edu>
 <b7d03393-79a1-4457-8ddf-e0d141e4b3e9@linux.ibm.com> <c0a08333-c236-4e41-867f-d94bc34ede6b@columbia.edu>
 <b890e4d8-a1fe-48f5-b578-4d4332b16dc6@linux.ibm.com>
In-Reply-To: <b890e4d8-a1fe-48f5-b578-4d4332b16dc6@linux.ibm.com>
From: Mani Tofigh <mt4022@columbia.edu>
Date: Tue, 1 Dec 2026 14:59:51 -0500
X-Gm-Features: Aa3M54pUQZpHphNKBoYTFptwr4_8Y1j102bfcsQ-qd87PUQRhgrIiTJYp5YLuQE
Message-ID: <CAE2e9Oz62kUCufdzBNkY+ujPugkustCzA0Lyj=jkNZ9Oubv3zQ@mail.gmail.com>
Subject: Re: [PATCH] blk-mq: take quiesce_lock when removing a queue from the
 tag set
To: Nilay Shroff <nilay@linux.ibm.com>
Cc: Jens Axboe <axboe@kernel.dk>,
        Mohamed Khalfella <mkhalfella@purestorage.com>,
        Keith Busch <kbusch@kernel.org>, Ming Lei <tom.leiming@gmail.com>,
        Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>,
        Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org,
        linux-kernel@vger.kernel.org, tz2294@columbia.edu,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXzy181kByWugN
 7ezvh2dEyNvW82SjeBDyg0/BZ3orgvjXCbZNJGTEnrjvSkNm6/0f3D9SPGVFLuK8jAeP7A8uQfh
 Id8/yE4veeIpmzFb/5uIuZxA0BauQrsuoHgoxnkdPzM9zZYEaXPmIzuIwJths172oJ2ctTDPEr6
 a/DY3cnbgSrlC8hpX5vwhzKCohTnkiAXr0RYPcmOCSRKVawOelh+1aGSa8KQsQbfHLzRo/kDaL7
 YYr3XpjI+XFSb4HxNqSIclP4VDoU2liDxRH6zA8nF5cj22YvRqrBWG/gTPhqol+crCARZJf532N
 m037pwn+WK1FF4NfGtfzOVcgEB1/hIvO82YudkZJNzmhQN022F8T4bA3Ru1Tzb1iR4py7562AA0
 rqRsLz1qtZHc66560U1GHjnWuw4myZRlf2yGawRlEfDAcUpCg+wT82Ws9lj5g8xdhl81DC14oOA
 vE4ofhVkt1bgJLtz97g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX6sED7+hkf2+0
 UNs0VsEVblCytBoDXP4IhKLRT5HLCaqFwsOmKqHXrCZBEYyRItDgprka36pDdo8LRL0wuio0AMr
 O2Mv5FVze+nZOnGdQAhntIiSPCe3PirP59ROpUv/dQvsBywrz5Dj
X-Proofpoint-ORIG-GUID: JWnolpcjxEKEeKiLWujTfK1bwMTkCgys
X-Proofpoint-GUID: JWnolpcjxEKEeKiLWujTfK1bwMTkCgys
X-Authority-Analysis: v=2.4 cv=bL+Ds/+Z c=1 sm=1 tr=0 ts=6b0f2744 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=A0y_DWxS2BwA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Da8U98TiO7q1upZEImrf:22 a=79PYxaXUQd1wl-QFWJnA:22 a=VnNF1IyMAAAA:8
 a=MiCkWXD84bel_eh0FugA:9 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=10 adultscore=0
 suspectscore=0 spamscore=0 lowpriorityscore=10 impostorscore=10 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079

Hi Nilay,

Sorry this fell through the cracks. Yes, I've been pretty swamped
recently so please feel free to take this if you have the cycles.

Thanks a lot!
Mani

On Tue, Dec 1, 2026 at 5:54=E2=80=AFAM Nilay Shroff <nilay@linux.ibm.com> w=
rote:
>
> Hi Mani, A gentle reminder.=E2=80=8A.=E2=80=8A. On 11/6/26 9:=E2=80=8A47 =
PM, Mani Tofigh wrote: > > > On 11/4/26 8:=E2=80=8A19 AM, Nilay Shroff wrot=
e: >> Now that set->quiesce_lock serializes both traversal of set->tag_list=
 >> in blk_mq_[un]quiesce_tagset()
> ZjQcmQRYFpfptBannerStart
> This Message Is From an External Sender
> This message came from outside your organization.
>
> ZjQcmQRYFpfptBannerEnd
>
> Hi Mani,
>
> A gentle reminder...
>
> On 11/6/26 9:47 PM, Mani Tofigh wrote:
> >
> >
> > On 11/4/26 8:19 AM, Nilay Shroff wrote:
> >> Now that set->quiesce_lock serializes both traversal of set->tag_list
> >> in blk_mq_[un]quiesce_tagset() as well as modifications in
> >> blk_mq_[add|del]_queue_tag_set(), do we still need RCU protection for
> >> this list?
> >
> >
> > I don't think so.  The quiesce walks are the only users that don't
> > hold tag_list_lock and I didn't find any other reader of the list in
> > block or drivers.
> >
> >
> > I'd like to keep this fix minimal for stable though.  I'll drop the RCU
> > and add the __guarded_by() annotations as a separate cleanup.
> >
>
> I just saw that now the changes were merged upstream as well as picked up
> for stable, are you planning to address the above comment? or if in case
> you're busy, I can help fix it. Let me know.
>
> Thanks,
> --Nilay
>
>

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823080;
	b=S5n+nT8zAxq8CsJMeivkcqBf6deN6e3pfQGZg9MJMLypL1OQwmTWRgfW/KsCTG/G5+bU
	 /Qh+xCwNcsaXbRNzCelXFn75ZlpPDnbFWya4KATmYMII9DhuAVMJ40H2Bu1vmpSbSnGnm
	 LSR7vS89hB9nnOmthPyw+w6P+d8tmXwn/KgsyKeBgyIp8Dbjtx+oqZpG+QmVJAMA1ltnR
	 3bkRmjj4GYiw/e7pfIZ1QYl3iepMvI1wzdRN3LdTYeTQziZHUBv4hnK8uHtcGMgrXohfW
	 k8YfHfY8+JewIuihwHKDVshcg4V1m96G8/czQ1OJO2rU5mf7SxrAPrjRRDc0Hvr2uHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
	b=JEZXocY1S4G/zWKOdeSC1qRgVVMosFIK/HaaBAFBmYWES9kmnbPj6JCSF8iwKGDxDspP
	 wSGKSJLHhltwqNN49W5WIMMnR150bgBUFDQxrlbmAP/N9zHOroQZBIbVZgLZ4Z8bCyRWT
	 vbDBk4zg5393pJaHfHtbaXOdMSTka1OLmHbiDAYStV95IZoJ3y93WIdNdtzdMJBfnveL/
	 uAqT9y7GDXsVS+4ONps6nL9BiTjFr6BxJ4OrdVm3saGaY2iQv4itSFPNu9gTrin9fATaU
	 XfnpHJGi3Uc24kQMJIC5efh/X2WbQYqXY1z7SGftDmaJ2BSnw9p3AHmw2ALmgAjQ7eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7hGPT32;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1DLbA3d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC443606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC443606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7hGPT32;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1DLbA3d
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASQsH423353
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 13:31:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=; b=I7hGPT32gZZXqkRU
	0YMMsW52Ue7K8I3/lMfN2N8HkaaskvYZF4EgvpbSsCSocDMuRiptdg5M2t/maEv8
	7H/cz4SWLN4O25+tMytKnsLkemsTtWgx+ttiyQvdosgRqVDIrHFiR3bVkjLnney/
	uso7rzPY7pbL2rUXPQMgrYSWwjJge1Iqie4ke+2rPd54+e+nnqYq5V24SqxN2xXJ
	ui6RCFn3Sf4myXY8PSZoILga6utDFyK6Vw1TunJ3W0m17xObIsX6Ti0gZ2C4mGgv
	Onuj54sbdJg2ayWR+mhEi6HL/TxyhliT++MOLDG8KEi/OlPI9fHMcauujvHRWTt6
	vEJ4vg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3wq2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:31:19 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f074b87307so8628205ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:31:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796823079; cv=none;
        d=google.com; s=arc-20260327;
        b=MaNu9Szo8nA+LIsHLKhPvue7wS/uwiDAgJdCevxKBWYlEoSuU6UkM5rTzCQcZN5r9v
         cJULBjfeMx+GSFZ9UH6AXTrPgtfFP7/RzJ6VlM5TjXC//7Ei3HeXaOt37XT+BZ0uvL3k
         5UqZTfz93VzceS90BygfuoZcvphx9e2wnwz9/dcbOPThqV4JGbtmSLPLAjaDrfaTsiuJ
         yJBMJ5OCprQ3xL5wpHC99YZDZmHomTN5X/NCDjkhQcg22iSehzzB2kK7qmSVUYJ4jnXt
         7aDq2+ttVceqnI3JfgnSufQ0R3TM0h7DjaOMgKWoiz8EFVFhoNoh+DN/0mdWVFDMNLpM
         js3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        fh=oFuxIz5vyIn+dRzr8sHVW4i5EJziy2IMTjjkzPOeb1k=;
        b=Ih6gYhpAYd/juZ6L7UMU+565CzdofLCUpNsj6zVo59C1BofJoSAHQYSQLmYQh3P9Hg
         hJuIm/YFCiN42gkwAzuPnGUVrwZ5lWXcO1OUtic83lq+QUPDNhZwz164+ZI+D0ZSzWLH
         mWi/mx9ERj0CXCnd5xPEh6CCv6XJm3ycveZdPCTdP9DphklK1kwpjjABsUki8bOJEFg4
         FD23MBVlRA+D1SxMZjkfqLjmRHXwMbIKPu+fKq2fQpUg8xhDZxDU6rL1pqcn8Qre2/hc
         86kkJxbJbGgrxCpCav5yNi+ssT506javKI+cfqb1O9LVrZ+UwbSjplXvjua8bw+LdxLp
         4bQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796823079; x=1797427879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        b=V1DLbA3dbzTpyA6zPth20ZG4I1SQ5ltNSxEN2EqDKQuGxrSOgABOFBT+T/wJRGeoTC
         jtpxQRb0Llwq1Hu0moMMoKDThbxEoGyANWAQ7iCUDdv5bUNJ00HamROT+VGzAlmDuGOY
         cmDZnzKaRnQPyxI00o3EPAP5yfcib36/mvLunQLDDNjg9hBADg0Hr101nFErubhXU8i7
         P0OC8F3ynkw54K4sOz7IeSiloRbEtFeV1MYlZLgd1CcIT57jRj+s5gkO2PI6HDX+s2Jv
         tx2BKdlwSnQIasuGUH4RVX3cWEqxqp6BkuKQHOVmE9prx+vUDrNCuztrGr4rbaODVdOw
         gsKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823079; x=1797427879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        b=awrbCIEgITyaHFLery/gK32TIol9MCLp3blt1tauJZfvMooVH6wN5GaIuJ2NGVojo4
         sS81UnJ3oAx/+lAaEsbi+b78wA0SEh5l7HSJp1NgZb7ckK1w78wu8k/zpD2Svi+f+QJ2
         lXhP5hqBnhs23GqVMbqD2VjFGo7ZjvHk4YQGbwTtDmXymSqyQV6/W9AwQJiVN+G7wRa8
         66xak3c+lBYC3bvqdy8sSCDVI3fG2OhGnjYE5THTWrSPxcC5Ty+i7W9fMDMJnVjV29ah
         gFey5QXhlzrMXDf7ZsyFvQt05Fh1NZUn3fsVWc3/M3K6FVZ5SOITnn96K6i2OERYguQ6
         kxow==
X-Forwarded-Encrypted: i=1; AL+hErFHWXjBfnafog3b/DcLPpnhWE98pQ7tlKiD8gaVRzE56w6bYek5plQs88DJA0BOIkQybTgS6ARqIAYymmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGxRK2YDtqDxcmvfYxPzJOMA7bG5ItF8+UjVfEHCUa2Q5X19N2
	v0i+u5L7+qtT0m3mEV8lQP2n9QOo9EiTO4ss/tZ4NbJjFIPIdscZDDBtImvZo3Baku49H7j8e0p
	Wf1X7wlwyQJ3d7eLPHleW+ufKPUruMAyQYaU6vpraCsM2MobejuUGR8l8JUc3/hsuqVc0+yW/e7
	Q/83WdU0smUY2OXiuadVj/M9WXcI/O6X4XWET8cAE8Wg==
X-Gm-Gg: AZFdTZcJWi7f1j5WemYBqBbG3Ry23bc8jiB4gbqysyB8sNw90BqGDPF7vJEzOgBAcqs
	T0wM61u8bbsuYu0MSU7fKOIa5MkLwNnOLaP8rFDi14EEVotRyun4bOJejnFxaOpeEmRxctdxwDW
	wzl+oLNBfE0/jlGje9RNVGtd4EceLdD5fWcgJgFDDHoiI5G6fhpAKlG6GukQ==
X-Received: by 2002:a17:903:2345:b0:2e6:136e:f264 with SMTP id d9443c01a7336-2f42c595e9cmr29791705ad.50.1796823078547;
        Wed, 09 Dec 2026 05:31:18 -0800 (PST)
X-Received: by 2002:a17:903:2345:b0:2e6:136e:f264 with SMTP id
 d9443c01a7336-2f42c595e9cmr29791275ad.50.1796823078035; Wed, 09 Dec 2026
 05:31:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
 <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com> <CAPx+jO-uXEgMr7LsyKgZJCBdZJUs6_yV0T5Edtj5A5kTxXR31Q@mail.gmail.com>
 <e82eb7fc-3acc-4eb4-bf7e-fb5626a9b32d@app.fastmail.com>
In-Reply-To: <e82eb7fc-3acc-4eb4-bf7e-fb5626a9b32d@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:31:07 +0100
X-Gm-Features: Aa3M54obne3Guc1168oV3_wP0f6kyfKi5N-jrrKQpLMsfXCtOlbFGu4Sot_s_8o
Message-ID: <CAPx+jO8ZeRhUu20ftUHo-8mDO-3vyn5bq0EWuS6bZq1PorJtuw@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a
 pending sync_state
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 6um2TxQtcdJu71W9sbQH6QlIx2VCworp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX5o7Momgp4lU+
 eNTv884JZrMM5PjzTeWOePfdumckT2Ru299tbZiJnLfkVCIho4xHdqi2kGwUOAVN3MnNFJ4avvs
 4FUbtFxpuQzhGJ7QlZ9/DacKXyIrVWirNyB45+vMSAEgt99TrHjlshizytSbCjpHnTL7R17fEk1
 bikyq1tESQ0b3Hn6/5oBa97/D9xFC7QN406Ksc9RiEcDB7L6Z/pYl2mNchxn2IazD6vIZGFuDJG
 9c/wD1OBdewm/IPECZ/ZUeogA210ecAwgLEIKY49hvqKpKbYa1xlLtYVA9Hbeg5120mLjq3xQPK
 LKf3IgXmFKggsb8RxZihxy9gDu1Qg7EMeaQXoJFgTH4I1ZTCsFGLlFmOyJuPQhbJUghgDb26N24
 25AHZQjsAvafb7ZUb9k9PDFlFeremDnkoDtR+CIKuKMURh9bjYPbToE6pCY0buqjmZHMH7oprHD
 fWmTmNgMSk3u2P2x8WQ==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b195827 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=15mrJedtZrGEv3mqjZoA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 6um2TxQtcdJu71W9sbQH6QlIx2VCworp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX3Umkzqlfik4U
 ENFxxbnSqni+9Yd1PQ2HaIw5/2XQ+oKvwhQwnSUS5HBLaL+rluhAyNz80VcMzoKUMnwRAtSpxkK
 DUt4dkBSjx5VWpBpBU/wvsxAjwsdFnE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

On Tue, Dec 8, 2026 at 7:26=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Ulf,
>
> On Tue, Dec 8, 2026, at 18:51, Ulf Hansson wrote:
> > On Tue, Dec 8, 2026 at 3:22=E2=80=AFPM Geert Uytterhoeven
> > <geert+renesas@glider.be> wrote:
> >> On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
> >> > The message that is printed when a supplier is waiting for a pending
> >> > consumer may in some cases be misleading. More precisely, when a sup=
plier
> >> > represents multiple providers that share the same OF node, one expec=
ts that
> >> > it's the provider's device name that is printed, rather than the sup=
plier's
> >>
> >> ... the actual provider's device name ...?
> >>
> >> > device name.
> >>
> >> ... than the first provider's device name?
> >
> > It doesn't necessarily need to be the "first provider" that becomes
> > the supplier, as that depends on how the framework decides to assign
> > the corresponding fwnode that is used for sync_state tracking.
>
> Before this patch, it always printed the first provider, didn't it?

Yes, from the genpd provider's point of view, that's correct.

Kind regards
Uffe

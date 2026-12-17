Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505451;
	b=ibQ4aUPvJf+sXZpCbn68rvFK057GmM92cFsHdbL2KKtFgT1pZxEyRnQdMQp2+aAKqn3b
	 FXwkIG4cRMhDuo+iHXSp6+80auVAahWOcNqQUm31cso+SH5jv6n/BabvxHqxlxyNOCerE
	 FcCiCFJZExyD8SoLrKzh5TzFlvY4BPjpt7rIxQtPcIByXLCjFj9gCBINPPLBkcYnG/Yj8
	 9Rk0PdEy7PqZx4rcI5tOsUl9vov8PCPLObnkryFwWtKUjnZ6TOppxXfxVXs1m92usMYcS
	 0NdwFuRN2RCiV+iD4aRiTMHzsEjI3v0VwU5EGTjFtpK+sNVrLw102kLceHVByH7Kr1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
	b=ftrGM3DlHtVLi36p7rURSihplcpHqpJ/NyXt6vOt9y3mFuAb8blkfgm5DIWbSMrvDHLZ
	 FvBuRMyi/Vl/vN5l3mlgKFv4OsnsJbX+FiElvWaC0gWj/K2bn+SfWcEnWFiTAzki5Mb9e
	 M3fpeoGQaUFw0uBLvBxVW0LsKJS9j+aTQVCNBSMjiROCO3ef+XAg/8QDS6NWIk/iKOp3Q
	 4s1PKyVXh7atUD787O1qL9EoxG66MZQN5tsVtBRB0CpY0YFr0ueEf98eQtYYC4LT867Iq
	 OllnoIy2ZNmCU07DXHeLzACzKrjvNmxHEsdA8ye4JrGPTGcHxe5EOHPy09sUZq5I1NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFTAaygD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exsw5jAE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B053606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B053606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFTAaygD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exsw5jAE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoouU3381402
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=; b=aFTAaygD+wk/uJF/
	Y9WC+51lLysLEUGXHGNZyANqTf04lkmkoDucNmp1jrHZFylSo4Q+2Geb1GT4PsCy
	TA6msA210zhkCCpCymAZOdDqANzYDesUU9LYSDsyfjusCRiwzfmrLv/2KyPXrYWO
	yUPdJRLHe1SibfSGxD68SNYwL4sKitrTYw+Kv9JtlUr6iG43AqNCnyGO9dWZrGvK
	mg6zM69ySTrrq5Eoh+ppIzCOgmkE2dX/tQSo28/cda1m4XfX6todWS9oaDP3xff1
	Utl/sF4+8743ywojp+03hmz0hpD5r9VXAw/3gSpqhzl+gTW6FEDIqVG7XQB7HRUv
	Skdc3Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghsj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:04:09 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so491870a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:04:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505449; cv=none;
        d=google.com; s=arc-20260327;
        b=AHh20aaDJ9Zp9bXu3+xSpiqpNI4/U4CAY5rfZpJe8tn7vA+WvWuqYUZ424dvW2Qgom
         HhQExDgjeKDqet08KWjGI96+ynclkcnkxyy5RAbRY2ghUwvLyVsmqi1qdR5wojZgTPe/
         cEaI5rFhagQsOeakTG1DRxWGTcxTFVr3Tfep+I6dsYChksXlhqaAg5RXdmWxO5PzKvFk
         0sHXlM65IJDnUTGhD2uJMczxhVU5EJSR2n+BrLxaJ/NvpEpFi+rDx600F6ZbNA0cP+Ol
         B7Z/JIJ9LxtlPMh8PrGTiC2piG+6nfiYNLNn20ucYWBkZV7bRheasU+XAS1g4TkHtQwl
         DOxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        fh=UtvVmkaYm8CEdHkwoQMBFJWV3XJm/f6LYy0cC740s/c=;
        b=GNk2UFLU/AqhVUUvjHcA1A2vIC0OvEPQKsKaahkiLJK30VG9aMdE1kRQENz8JLeF3X
         LABSCyXNqg5lHo9/yHTQfM9Y/fj7NB/IAX1kTU0B88cJJFqRToL5HVKpIWPJ6iLX6wDT
         KqGC2pACcu4Tf5t+3lrEx3JUKsRoYolC4gn432W27tukp9TXi5xVXSixoDy/Iu5GeikG
         UchSZYGaJBoeoBSIa7tfx/5CGftuShSVMkHKpK469hmx08eioKSuzn1J30HlOvJzQX5p
         rWaDDA5VhbNywOQ9BTxM/PFYXLFFJJrxOzCgdLTlBhPO2r+GwN5LPDp6QKjXJ/FbQWEO
         12kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505449; x=1798110249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        b=exsw5jAE4suYKlB0cz9L2HbT1fogzTxcbMoYF/HuP06BKVFsrhJthU2wNZcuKp7VbC
         UWNF72UCCiPBe3Y8Z1/9JH1BOIxDDGWcpJW5a79NHZ23oFTzpCQzXboCYS5RLmLKErDS
         QdJ6dc3uN2x/eo6uuACw6G3Kd8VmiUykPgAEoXwbyKJzE6s1iiFTrIltznsuZe7b4jGh
         7kM6yERr2tFx9oVgYGi+UTKFPNhdkX9A3HGDSOKufTTuYfOHmxdFLxSq8JUz1xjXuwoc
         1uMyJGsDdPK3AMfyIlM/Fzj+J3Q1TJWNQuZ42S5oU+2uMijRcG0R2vuEhDdjp3Yx7EiL
         jnCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505449; x=1798110249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        b=kls+qepWH/b2Wj49l0pzr8LGmsOBbLR01ukmDhHZu4Fzcc6YtHVyQ0hom+Uj6g1I3z
         xil9ysBmaanMA2rp+dLM06QemLGlNiOb/WdN/wsGgub40OWUk56Fqjkz5nSrMg81V/yA
         VdSc78i/c4ybFGM5dYFgjHzevlt6OBWoET/VAnnors7VOgMvuKaCfm0W6SVgXzu63sj6
         SId3FJunm93o/tA+GXWVV1IuniRDtCys3Gn3cmW9S3Q7oBnH2jVsTVs6FQrDQYEMefUi
         YdUyARul+KzUcf3YRZAf7AXnEAVfA1TvJCW5H14nRAN4L95i3yID7imh5kjYMxifJxev
         NR/w==
X-Forwarded-Encrypted: i=1; AL+hErGGhd+BSB6WdQmWWvfpVgUqKSUKx0r7o+b5hJDPz7nR8XcCAg2GacUvuP0DddVb390ZNyEX8A7I2RnGG8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXcAxxVOZHFuag/Z5dog0I6hJ8ClkUjWDVk3Pb+wo1omU9MrD7
	gQSM5zOYFn1U1uEXt2h0G4mn9lLuomTuENTUT8SC8S4HlXbpJyORMO8kI7nxUs5K6PztfReCwSL
	oNB8SZJdo4TKL8rnwTwaG098Gk4P7w87PROWX1EUll7GIZhdlEl6QBlqqIJSoaX0kK5uJeoogVt
	LlYEehJ2fQeKrd5vAVXx8g12xMfv27lYk1jtJeE9sO0Q==
X-Gm-Gg: AZFdTZcdyOEb/d6SpTQTxkw19C/d3Tb8v8r9HvLeJ9VZNbnASidsRLAQi5gRaa0dy1P
	/ngitKtVIiucVERRc4sVpomiTMi1SDByzsQ1uIAHpbV81B2VPwD6G24PmJPL2i/QFLSaiD9xQXQ
	QAxGxQP6Y1+hSWg5/07P96TzkEvN5GYo3RratK0bTJSCMppeu5TzUF//5Kk6mugqaWT9re
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr1718781637.4.1797505448894;
        Thu, 17 Dec 2026 03:04:08 -0800 (PST)
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id
 adf61e73a8af0-429e58fd8fbmr1718754637.4.1797505448415; Thu, 17 Dec 2026
 03:04:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
 <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com> <DNMIQF7HZ6IJ.2VVVDCVPCXM5@kernel.org>
In-Reply-To: <DNMIQF7HZ6IJ.2VVVDCVPCXM5@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:03:56 +0100
X-Gm-Features: Aa3M54onpF-dFiyDy-AIWORoT_Ti4qQg5Ne7pXWyie1oi3OlACyfcwXZoXgaKxA
Message-ID: <CAPx+jO80mWVdA_i65sb15DhrLh=2TLq7KcNEqsbbeOc2=euaKA@mail.gmail.com>
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
To: Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, Geert Uytterhoeven <geert@kernel.org>,
        Brian Masney <bmasney@redhat.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: xnd3lyYZ39n1mx_ycCdLmaPNRv94xPi7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX1ixzidJX5LNB
 gNaj54wmDWP5arQuB5fY+bXZWyihNvRUmg9n969ZbzQeQ/Uzb8FOX272/CCJuTUGYC7GZEQbH6P
 Zd0q1oAwGtjihlzfEn7MfSJ2OIR4309b4WFN0QlmndLL2OHiK/oUpGJoHzDtSnIVOPTBMtLxwfj
 9mnH26LPMgaHmdzq0o3Pl1qlPBvi51nTMd05xMC/WUgHd3NObxgcQHMQi1+CApV0TAcMu4WDHJz
 yqL79jk+TnYMFtO4/wCpZDrNc45S9RrSXjc0NkDZQJiP674k/CfCd00kSYEFoFKQsxJp8pDztWL
 Gyxo+5HqTbkJQCZpneyqwKlzsiMz8KYLBJm5GDXcfRw9AWS6ooloYClucJImqVXoZRCuB2ZK6Vg
 ETwFFtiInGZBRSe4Qr01I6Jqv1S+hhIqjsptKZi2IJxta80LVXBUgxAF3L51DOXqqnpb6PIhYp8
 +3hdN92jASvDFE1TWpw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXxJdyBrSIJpqG
 dCn7skkXG5AVkJSn2eVYpoSNFQB/eRRc8n2db6/FLQRHXiHx6QFgm2bNIHKx9n5IA7iODgMAhoC
 fuLGHuNlD2gj9JdpLuTaRgxjsDS6Lvo=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23c1a9 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=MBQc39Y7Z1S76KaSq8cA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: xnd3lyYZ39n1mx_ycCdLmaPNRv94xPi7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On Wed, Dec 16, 2026 at 11:42=E2=80=AFPM Danilo Krummrich <dakr@kernel.org>=
 wrote:
>
> On Wed Dec 16, 2026 at 4:31 PM CET, Ulf Hansson wrote:
> > On Wed, Dec 9, 2026 at 2:25=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qua=
lcomm.com> wrote:
> >> Ulf Hansson (2):
> >>   driver core: Fix race between sync_list flush and driver cleanup
>
> I think this patch intermediately introduces a potential UAF in
> device_links_driver_cleanup() because it introduces a path that can reach=
 the
> dangling entry fixed by the subsequent patch below, which seems a bit
> unfortunate.
>
> >>   driver core: Fix use-after-free for devs in the deferred_sync list
>
> That said, it appears to me that simply flipping the order of the two pat=
ches
> does the trick.
>
> In fact, this seems even cleaner since we now introduce the helper straig=
ht away
> and simply reuse it in the subsequent patch.
>
> > Danilo, would it be possible to pick this for v7.5? There is no need
> > to queue this for fixes for v7.4 in my opinion.
>
> I applied it with the order flipped, please let me know if there are any
> concerns with this.

Makes sense to me, thanks for helping out!

Kind regards
Uffe

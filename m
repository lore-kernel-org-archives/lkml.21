Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300859;
	b=g/cDUvC1hxCpX5yNUenbTAwJQKiHYRkBsuDAUutQAeSP1dZT80d9kUqd0OHdbZK4K/Qb
	 37bYEfv5B65PWmlJrnONJwWPGvdp0Bn1sjGaJz84ueQCRUEpiYwr0U3tr8N+xIJzfkYYX
	 Pyjo08Pjs74DGHCdqFZLUgD5ecgf+OTn6fZ4e0WtX9PzAImq7OBh6DHtsl6f2o5Ep81BX
	 elWKy0CE6QM5nlxJvMWr9hX/1kZksRws5o3nZu312Q8oF2oM7dfI7j7q0iH/amEFIl1WK
	 yxrHVrqQr+kma6h9QNUe0CfJGm4yvze5YCUz4BdYJnOErhupo/qpYUekgSHzDhSfFiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qEKMXdol6o1OB90KGlefKxhFrbc2pR6tvkE1hM38eAk=;
	b=HV/gvXjqYeV5F63RWdPylZh/lLbtD2tEPiiiENjVIazDYgG70H2KvY79HQdr1DL/uqOC
	 DH+q2jmyLVmica9NbzcL16kkDGrbgq0K/3bPSCvSqcpLXykhRz8oqe8NqLwK8hlzOdNiD
	 XGEV/7q1/i+r2cFvaPIF1nzar0jtg7eOLTdyxUZLq/OHOSbX8VwUyQLDO5/SW4k/XRiy0
	 nsvHmeY128xORuwdG+QYJanE8sv0JIzUGMTbxq1BCgmlTiZWxqdb+FkiSseoUNLXxiKrf
	 4Qu35vluOJatHMIFWKcLQ5bjzMwnf3qMLLp0EX3A1tO6sJar1IMc8kRiq3ElwDzwylQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fWiF2nqp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i0D/5hbw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100C8606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100C8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fWiF2nqp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0D/5hbw
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGdvi3324077
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:27:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qEKMXdol6o1OB90KGlefKxhFrbc2pR6tvkE1hM38eAk=; b=fWiF2nqp7pqQDu3O
	5elPc1D7h+X0hmSJa47rC2wRte4Q4+lgjvtTEzulRQrbzDAkbFBNrrRr7ubrlil+
	Qq0777vFbOaR7aZZ3DrgM/fzHwk6bis2gc9ZKiIqDZTh9xns/3WD+hLrNxXVvOD9
	r1oA6qpOn/ysgiKmQXeyR9YjyLdaIe44FVIA06HHqjLTe4PF89zDy9TR1preG8Ux
	jsN0Py/WFmHprrZSpMtFc8RTMq29RKMkV3J8m1cUj2/6EsGtrCfPwN0udsOyV2bb
	obYL3jeuw5u6EcB5pOK65UO6EyCVTbcX4vdpw4X6NVTc5UAYidE9+HvPhWgpYaTm
	bnA0vg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79ug3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:27:36 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-946038e22f5so1748957985a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:27:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300856; cv=none;
        d=google.com; s=arc-20260327;
        b=dfrgPfTuFui+7ydKsjP/L9qQCxBCmhNVJPEBJhNAH2WnQ8nOi0Q+JB5rrdo2Guw3MS
         s0/luq0ddTA+oP3msXqyVBWPAdIGInNh/fgaVTgc1WU7x00pggy+NCAp9UlTGRIYIErH
         +dB0qtAVpnKwtYsJnLABl3/hvUG3Lq8xM7vjvgEfM9zW9CunAFw7qvHuZ0Vb1o7VorB/
         ypaYuzPWhFiA0mVa/lkgjzi/tvtOmOiOAaP9trC2t5brncDM0kAvbIu7ty0fjITl88yf
         g03LBk9BkCcuZC5le38wdEPEOCkrgy8ueLINGxfDZp2H1pKweNSt7Ff8rnN7gt7CDgwc
         2VdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qEKMXdol6o1OB90KGlefKxhFrbc2pR6tvkE1hM38eAk=;
        fh=fPpljv2eKkED8/11wuvhM1aq3DiwyCWEx0l5wwoLrGw=;
        b=Wg11qS62GfGBVnMjrZ5cxaAHp+1haBH+tYT8HIbBOLE+7YC5iiquBlIRJNSrDNqw5n
         KXVmKDvD97PRK1muw2Fp/5RD90lEiBMQjm8t2PQv4qFKl2OJaaGY5N3ntEZPimbNSEJA
         Tx8WJkuWwZ7Nvmuy5FrV/mIrkcfJj9PUbjLyyzl9RrT8x/vMuTQ3Te7tpB1wdwU95DXW
         P+BjJCLLnQULtfVLJxJc3LngNFYWsrOd1aeKppZ8TOC4djI9EeZAGOrn2AWyrxL56lRW
         LpskR2EYQ5Nm1hHXoEPLfI8EPQk163NfsW72vVA1KJzPEu0Q7Vxh+m28QcTMqORKuFJ6
         tvlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300856; x=1796905656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qEKMXdol6o1OB90KGlefKxhFrbc2pR6tvkE1hM38eAk=;
        b=i0D/5hbwgAXoD9I6iyQXBrFp+gm6ddtv1F1ykftLP562Nx5OWFg21Wyf+5S3f7Zxff
         4qk1PSAY90cPSodbPoDH2LUPMb/+6aeEwYmi8RjOGvkWMvzfKb5PvnNN/r64kkFqEoon
         ruu+L25QLj+F9A/bhMxEQnUe/r+lAQXHYMZAEY4BLeEwIH7XYVwP9CFmTutNDqmTpJKO
         tzQuhnkVd2JLyC5QSxviOHDc91t4a2Jz3oet1WB0EsVcCZNzb1mcObM/ZTVD2iay7vx0
         LRgqht0dCaZYNhRlIbHsctOzMd9T/QRFEnF4YrrmuslqTJKXRt+TBs3uMn+ZT8KSD+Ye
         nDtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300856; x=1796905656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEKMXdol6o1OB90KGlefKxhFrbc2pR6tvkE1hM38eAk=;
        b=hfYcDj8GZpV1kU6ZkDEu3qF8VV2C8IHhHizfK+9KQDmaq6GGd2OFmq6NyTrrAawtl0
         62lgMlrTELTlD89AEX3qjq03thjBMQG/sOiwQ79eAdUKZXMUh7GiDzfhOTx6Q/oFbxW4
         u/KiBzW1qWGdgKT4Sq3gcPU9CXVfpxK668DWRqhSCtW8c2cemEHoIgTz2f2jP21dkz9d
         JeiLzdaZOIrZRBt2KXl2LB7F1RBbyKYxmyPHRuPMK01qOfCn13U6cbKKVHPYlMUpe4Dj
         R+IFL631UwnX8oRdG54JB/BuoZei59FGBD0RV2b3mJfA6MHC/HA1AjQ8I5I3j8aV6/Cp
         rSqg==
X-Forwarded-Encrypted: i=1; AL+hErFamrYZ3+q7v7NLVXEEkvIa+KyNolR3fYb9WXbpd2A5/zWmU8Gh/OsQUI+XdPQ32wCZtBB28NqnWH0hfvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9j/qGhU56KfuJbsBLPpnefarKHJHcH9S0pC99PESacOraF+D6d
	9ZHMZ0lBHsgLcDAJOqRN+ww95j2+0u7O9gR9LQMk3WJ13gBIVEYVNx6AJbwtETdM1zcZv8YI7qC
	4VTOM7CT83lx7/HcAfG/vO+SMVuIucz3ZXyqXA2xXflmO3Ji79Z5olc7TvxV6SJhDT/L63VlWn2
	krLOaqPtDunDd7vG2EwIOWkxWfFCrT0v8WJE7fTJMKig==
X-Gm-Gg: AZFdTZdqPsYW1trxraMYAWU5/qVXVyGqy1q/HxEhQhKhJBfHfcf9eN/w8cKQanVrBrH
	RCMn9Zt7qkwnrOGXK7eWXPgAzl9eYDZE0hAKVgYW4s2/fJovQjlq1JtrVM06UjR4Z91JuiMzDCC
	dpUcuDphNUPPLR586ikc+M/xIqFPYmnwMlgStA9H3kx6YbGAdo/bUMJEINsrP4Q7rE7e/YfC3a5
	5FCXhOER1tvqvpbfbedfcH0Bk0uuzLuaCHYCCjc/B1Bq6FkGhTFDsH+7KRpIpTpm3Et8YfwyJ8=
X-Received: by 2002:a05:620a:a98e:20b0:94a:10ce:64b4 with SMTP id af79cd13be357-94a10ce6762mr3494117085a.7.1796300856098;
        Thu, 03 Dec 2026 04:27:36 -0800 (PST)
X-Received: by 2002:a05:620a:a98e:20b0:94a:10ce:64b4 with SMTP id
 af79cd13be357-94a10ce6762mr3494114385a.7.1796300855559; Thu, 03 Dec 2026
 04:27:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
 <7c3d76ef-3f87-478b-889a-cdc6e321d83c@kernel.org> <CAFEp6-3oXoGqQi1KxLVz_oByT++JP=JvVSyKGNBfLo+Rw4w2+A@mail.gmail.com>
 <841dec9d-dbfb-410a-86b3-16c4b7c6d295@kernel.org>
In-Reply-To: <841dec9d-dbfb-410a-86b3-16c4b7c6d295@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:27:24 +0100
X-Gm-Features: Aa3M54oygQuLkjY5XgVMUcvc3wPBaHyQBhS2X515N-iDmJemfmU20ykmp82XVtk
Message-ID: <CAFEp6-1DxudQ6OSDS9QqTeKLMETYabaSWSO+qLrbB6Q17B0Rdw@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] nvmem: Add byte-mask support for non-contiguous
 byte selection
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX9M2delq9kVB6
 bs4BChoTkOa2pA22Mdm3Y7rLTcd7EAUxU+y11CWr0mU8NgLsZI2J9+RbL8Ls+fjNTnDGXYe69oO
 8qqSCT2Cts8KLEhlBtZm8f5BZwn+gtEIeilraT+xBf277kFUBHfku1Go0wm8mx/ijac7hAigJPB
 YlsrGZsQgnAQBKMxlG6J4xEPVsQTzLp/Mz8n6z+PjN+LvT3JqG0ptfw+gjhn413VcVjv41Ko6Bx
 hROtVBP3zuVPA9NqI6vAdfQ21niJag5zL2EQSakzGByvH3f8nVfRmUCRbJCLe4ROJrtE2FtIAYV
 Qtf9nPgBgRsxhq9ak05xcpasedawIVqx2u5Y5IvaIb2bRXDSYb6TRRicdCOYTbbC5kzJMJl+5fW
 ifPc5J8WqFl+MEAM6i+VUmFLC1wb2kBjTXrt+LJUhIVyK3qZu/p/9rOt1ZS7T7dKPDR+Kjz6RgD
 UMO5NeD0510xIbOJUpw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX5bUQ3dbum+l6
 gKIU4VcGx15MD13ycEqv7kqxC/bRk+JXiRyX5kKVqJaNO1MoD3BnXYCDAKV/dmk1DyH2vJlVuqk
 uEbdqxNWtCK8dsxRwLsVD/kU6XtAmj4=
X-Proofpoint-ORIG-GUID: thYbZy3c6-fays937zqmQwMpwAxFr1mR
X-Proofpoint-GUID: thYbZy3c6-fays937zqmQwMpwAxFr1mR
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b116038 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=pvFaxREM-dAbU0AhVkYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

On Thu, Dec 3, 2026 at 12:31=E2=80=AFPM Srinivas Kandagatla <srini@kernel.o=
rg> wrote:
>
>
>
> On 12/3/26 11:26 AM, Loic Poulain wrote:
> > Hi Srini,
> >
> > On Wed, Dec 2, 2026 at 5:30=E2=80=AFPM Srinivas Kandagatla <srini@kerne=
l.org> wrote:
> >>
> >>
> >>
> >> On 12/2/26 11:36 AM, Hongmei Xu wrote:
> >>> Some hardware stores NVMEM cell data in non-contiguous bytes. For
> >>> example, a MAC address cell may span 7 physical bytes with one byte
> >>> unused, requiring the driver to skip that byte during readout.
> >>>
> >>> The existing 'bits' property can only selects a contiguous range of
> >>> bits within a cell's declared region. This series adds a 'byte-mask'
> >>> property to the fixed-cell binding and implements it in the nvmem
> >>> core, allowing consumers to describe and read cells whose bytes are
> >>> non-contiguous within the NVMEM device.
> >>
> >> This belongs to a custom nvmem layout driver not in the core.
> >>
> >> For that reason NAK in the current form.
> >
> > I think the commit message makes it sound very specific, but this is
> > not really a new layout format. The underlying storage is still a
> > fixed-layout NVMEM region, with no header, format parsing, or
>
> Fixed-layout as it suggests is fixed and i dont think we should try to
> add more post processing to this logic. That way it keeps simple and
> most common usecase.
>
> --srini
> > variable-sized records involved. What we have here is simply a cell
> > value that requires some translation before being exposed to
> > consumers, similar to the transformations we already support through
> > offsets, bit offsets, etc. As such, introducing a dedicated layout
> > driver would effectively reimplement fixed-layout with a
> > post-processing hook on top, is it really the right abstraction layer
> > for that?
> >
> > The requirement itself also seems fairly generic. Rather than creating
> > a dedicated layout driver for each such use case, wouldn't it make
> > more sense to support a generic transformation mechanism, through a
> > byte map/remap property. Could we reconsider this approach, possibly
> > with a different implementation shape?
> >
> > Alternatively, if NVMEM core is not the right place for this, we could
> > still keep using fixed-layout and introduce a dedicated cell
> > compatible (e.g. different from mac-base) handled by the generic
> > layout code, rather than defining an entirely new layout type.

Ok, in that case, would you be fine with the introduction of a vendor
agnostic layout driver such as 'mapped-layout' or 'composite-layout'
that would handle such more complexe but generic processing? Or should
it be a vendor qcom,composite-layout driver.

Regards,
Loic

> >
> > Cheers,
> > Loic
> >
> >>
> >> --srini
> >>>
> >>> An example: assume a MAC address is assembled from efuse registers
> >>> 0xFFFF4320[31:0] (bytes 0-3), 0xFFFF4324[7:0] (byte 4), and
> >>> 0xFFFF4324[23:16] (byte 6), with 0xFFFF4324[15:8] unused (byte 5).
> >>> Map the efuse region as an 8-byte nvmem device and define the cell
> >>> skipping byte 5:
> >>>
> >>>   efuse: efuse@ffff4320 {
> >>>     compatible =3D "...";
> >>>     reg =3D <0x0 0xffff4320 0x0 0x8>;
> >>>     #address-cells =3D <1>;
> >>>     #size-cells =3D <1>;
> >>>
> >>>     nvmem-layout {
> >>>       compatible =3D "fixed-layout";
> >>>       #address-cells =3D <1>;
> >>>       #size-cells =3D <1>;
> >>>
> >>>       mac_addr: mac-addr@0 {
> >>>         reg =3D <0x0 0x6>;
> >>>         byte-mask =3D <0x5f>;
> >>>       };
> >>>     };
> >>>   };
> >>>
> >>>   With byte-mask =3D 0x5f (0101_1111), bytes 0-4 and 6 are selected
> >>>   (byte 5 is skipped), forming the 6-byte MAC address output.
> >>>
> >>> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> >>> ---
> >>> Changes in v4:
> >>> - Add nvmem-layout eFuse node in Nord dtsi to expose EMAC0/EMAC1
> >>>   MAC address cells using the new byte-mask property
> >>> - Update cover letter usage example to use nvmem-layout style
> >>> - Link to v3: https://patch.msgid.link/20261117-nvmem-byte-mask-for-s=
plit-macaddr-v3-0-c02177658f66@oss.qualcomm.com
> >>>
> >>> Changes in v3:
> >>> - Align cell->raw_len to word_size in byte-mask branch to avoid false
> >>>   unaligned error log
> >>> - Remove redundant nvmem_validate_byte_mask() call from
> >>>   nvmem_add_cells_from_dt(); validation already happens inside
> >>>   nvmem_cell_info_to_nvmem_cell_entry_nodup()
> >>> - Fix DT binding commit message: remove misleading "multiple reg
> >>>   entries" comparison
> >>> - Update cover letter description for bits property limitation
> >>> - Link to v2: https://patch.msgid.link/20261116-nvmem-byte-mask-for-s=
plit-macaddr-v2-0-96f4a0c08264@oss.qualcomm.com
> >>>
> >>> Changes in v2:
> >>> - Move nvmem_validate_byte_mask() before the nbits block so byte_mask=
+nbits
> >>>    is rejected even when nbits is set (mutual exclusion bypass fix).
> >>>  - Run nvmem_validate_byte_mask() after fixup_dt_cell_info() in the D=
T path
> >>>    so the provider callback can adjust cell info before validation.
> >>>  - Set cell->raw_len =3D fls(byte_mask) instead of nvmem->size - cell=
->offset,
> >>>    limiting the physical read to only the bytes needed; avoids large
> >>>    allocations and read failures on providers with protected trailing=
 regions
> >>>    (e.g. sec-qfprom).
> >>>  - Tighten the device-size check to ALIGN(fls(byte_mask), word_size) =
so
> >>>    word-alignment cannot push the read past the device end.
> >>>  - Zero-fill output bytes beyond the last selected byte with memset.
> >>>  - Simplify compaction loop guard from i < raw_len && i < 32 to i < r=
aw_len
> >>>    since raw_len is now bounded by fls(byte_mask) <=3D 32.
> >>> - Link to v1: https://patch.msgid.link/20261113-nvmem-byte-mask-for-s=
plit-macaddr-v1-0-138f715f18c1@oss.qualcomm.com
> >>>
> >>> ---
> >>> Hongmei Xu (3):
> >>>       dt-bindings: nvmem: add byte-mask property for non-contiguous b=
yte selection
> >>>       nvmem: core: add byte-mask support for non-contiguous cell byte=
s
> >>>       arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addres=
ses
> >>>
> >>>  .../bindings/nvmem/layouts/fixed-cell.yaml         | 21 +++++
> >>>  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
> >>>  arch/arm64/boot/dts/qcom/nord.dtsi                 | 22 +++++
> >>>  drivers/nvmem/core.c                               | 95 ++++++++++++=
++++++++--
> >>>  include/linux/nvmem-provider.h                     |  8 ++
> >>>  5 files changed, 141 insertions(+), 6 deletions(-)
> >>> ---
> >>> base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
> >>> change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
> >>>
> >>> Best regards,
> >>> --
> >>> Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> >>>
> >>
> >>
>

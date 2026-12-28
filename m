Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492649;
	b=x4xRb0z/Wu5K2cysQM83zr1xgU8jeAR2R//Sg5/BMrRWzrqwYi0q7uJoGkp0OlQpUUkZ
	 wlZN/0kNMy59R309hhTgvOuWvL3ttJ08JZQpGlayMmtW4Xoxdl2dBk9qtiPN9aq45QTIx
	 9tgwuGaPLNw7aiWGsXSo76leTiVRTyrswNK9eNzXUm7ZdiSRAohK+sRvaHrkag8RdhjFe
	 3rJy560W570teOztWwshTmKJVRndsYpmE0NVUPYjLRp7ASXbaQQYOUaosEeRO3qSgnGNV
	 1W9oXRuPYWO909pBoI4upgfal8aa89zkIjwAR+YG8r3RqBiLxXjR2YgWW5eAcWyrxvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492649;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received-SPF:Received-SPF:X-ThreatScanner-Verdict:IronPort-Data:
	 IronPort-HdrOrdr:X-Talos-CUID:X-Talos-MUID:X-IronPort-AV:
	 X-IronPort-Outbreak-Status:X-MGA-submission:Received:Date:From:To:Cc:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-Mailer:
	 X-Zimbra-Message-Verification:Thread-Topic:Thread-Index;
	bh=eEwFWr8dH57FVJgEe63tz+XJW7JLpzxACxS0NVfsKB0=;
	b=kRxf4OvL3Ah403H8yu+fgcHaqicha5lTzb7kGNERZDJKP4hT026KdGCdZ0E+u236W/SO
	 W1r1m5Orusllx1scAqWZnGaa76sQ2ME9yUz8HQqP62tO06O3/Vvw/rHngfMcAMXb6gMVW
	 6CAeVcPUaWMKdUPxiinUEZ8s/oJqJMJ/lu0w3SFqP+smW6CxgnvW/5BAaTDFIlcaI7+Qd
	 1AdZgxTk2fGHcaEHSME1xqCxaxdjBnS0b2BgygkezEI38pZJKuvXLMe85/kQp3h4zFqFB
	 ZR3apuHgKSP5aiLoO0QROH6TzfVLUoohnUAH4Hg+P2nstXaPqBkYowkz7nbBUyEmLdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="ULV/0pak";
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C80C606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C80C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ULV/0pak
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:message-id:in-reply-to:references:
   subject:mime-version:content-transfer-encoding;
  bh=eEwFWr8dH57FVJgEe63tz+XJW7JLpzxACxS0NVfsKB0=;
  b=ULV/0pakAj4O2Vnjj1uOYEQDJxHMONedubMxQdGto6/XXYFD7E6MzjjQ
   vCs9rxTyNOXZAvOVDnESUVo9yA09mM0lTwpah/ACPaOBSMm/wrrbL1Tu7
   UDD2o6GGgvpIYu2LdS5bDH3RKzb+84v5utIuFrPKjMudVgL65NJlq2RDO
   c=;
X-CSE-ConnectionGUID: 6MBYdxgsRiCL/GQOEeZQeg==
X-CSE-MsgGUID: gaHdcwixSZW3OHIUhx+S7g==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=Pass smtp.mailfrom=julia.lawall@inria.fr; spf=None smtp.helo=postmaster@zcs2-store9.inria.fr
Received-SPF: Pass (mail2-relais-roc.national.inria.fr: domain of
  julia.lawall@inria.fr designates 128.93.142.4 as permitted
  sender) identity=mailfrom; client-ip=128.93.142.4;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="julia.lawall@inria.fr";
  x-sender="julia.lawall@inria.fr"; x-conformance=spf_only;
  x-record-type="v=spf1"; x-record-text="v=spf1
  ip4:128.93.142.0/24 ip4:192.134.164.0/24 ip4:128.93.162.160
  ip4:128.93.162.3 ip4:128.93.162.88 ip4:128.93.162.27 mx ~all"
Received-SPF: None (mail2-relais-roc.national.inria.fr: no sender
  authenticity information available from domain of
  postmaster@zcs2-store9.inria.fr) identity=helo;
  client-ip=128.93.142.4;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="julia.lawall@inria.fr";
  x-sender="postmaster@zcs2-store9.inria.fr";
  x-conformance=spf_only
X-ThreatScanner-Verdict: Negative
IronPort-Data: A9a23:nW3DXqzC2AAQ/uDQE856t+efxyrEfRIJ4+MujC+fZmUNrF6WrkUGn
 WMeXT2DOPzfMGD3KI13aduz8ktV6sDRy4MyTwdr/C00HyNBpPSZOdnIdU2Y0wG6fpSSFho/h
 yk9QoCdd55sFie0SjOFaOWJQaxUjPnQLlbEILeafHg3GUk/EH1JZStLw4YRmpRvjcWyHzSDs
 Nbzp9y3EFK+0laYCEpNg064gE0p5qWaVA8w5ARkO6kR5g+GzRH5MbpETU2PByugKmVrNrXiL
 wrz5OnR1n/U+R4rFuSknt7TGmUWQqTfNBS5kXFfXa6vmHBq/kTeBY5mXBa0QR4/ZwShx7id+
 v0U3XCDYV5B0pn3pQgoe0Uw/xdWbfQXouefSZSImZf7I0XuKxMAyhj1Za08FdVwFu1fWAmi+
 RGEQdykg9/qa++emdqGpudQassLcuzBDY8PtWpazBr9StkfZr3OcZzH6ooNtNswrpgm8ff2d
 cECM390cBPabkwJO1ENCZt4kv3AanvXKmcI7gPO4/NruS6PpOBy+OCF3N79eMGORMwTmk+Hr
 2bC12X/GBATctKFodaA2in13LaVzX2rB+r+EpW3/95mi0KS1lchN0YxdXqGoen6sRGxDoc3x
 0s8v3BGQbIJ3EGvUNTndxK/p3GAs1gXXN84O+ck4QeE0bHf4wuxD2MBCDlbZ7QOss49Qjgjz
 RmRltfoFRRutbSaD3yHnp+QrDWvKW0WIHUEaCssUwQI+Z/grZs1gxaJScxseIa+idb+GBnr0
 jWSpW4/ga8ShIgFzc2T/lncijTpqpXXZgEy4QrTU22/6R5hf8iuYInA1LTAxeRLN9zcVUWGp
 nVV3cmY9uEHS5+X/MCQfNgw8HiSz67tGFXhbZRHRvHNKxzFF7+fkYFsDPVWNkxyaIMfZTjzb
 R6VuAVL5ZYVMmHCgWqbpW6uI5xC8EQiPYyNujPogh5mY55rdQbB8jsGiYu4wTX2iEZ1+U0gE
 c7zTPtAxkr2xUiqIPRaigvdPXIWKvgC+F7u
IronPort-HdrOrdr: A9a23:S7ib3q+lD6dbQdq27oduk+AII+orL9Y04lQ7vn2ZhyY4TiX+rb
 HKoB17726XtN9/YhodcLy7UpVoBEmzyXcX2/hzAV7BZmbbUQKTRelfBMnZogEIcBefygcp79
 YZT0EIMqyIMbEVt6vHCXGDYrEdKY68gcSVrNab/HdoRhpjL4Vt9R1wBAreLUFsRAZHD5IlFJ
 yaj/A3wQadRQ==
X-Talos-CUID: 9a23:gPOUxWxSaRwWa1gWBmpdBgVKP+oUfm3S103RCGv/Jl9OZbCncFKfrfY=
X-Talos-MUID: 9a23:VDERaAm8ztcRbdj/M+GKdnptPedk6LuvGHs/rs4hm+i5NTwzAGiS2WE=
X-IronPort-AV: E=Sophos;i="6.29,132,1794870000"; 
   d="scan'208";a="312128687"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDHeqd5UveLQ1XAtPbTbYlmXLfKN4DmsK9p/X+?=
 =?us-ascii?q?dsBTXxlbXQIHQwf/OG61J/Xw4Dt9PcHIZhLlVz20EQM/gg9HqhVohzCQ?=
 =?us-ascii?q?Ho+Jx0SQf1q1zwp3CiJIQO7FKnLiUGRnPFopD5qQiDJXDHSZcpClqm0s?=
 =?us-ascii?q?SFwLApBeqOaVOXEYYOhl78wQ=3D=3D?=
Received: from zcs2-store9.inria.fr ([128.93.142.4])
  by mail2-relais-roc.national.inria.fr with ESMTP; 28 Dec 2026 22:17:19 +0100
Date: Mon, 28 Dec 2026 22:17:19 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Marco Elver <elver@google.com>
Cc: Bart Van Assche <bvanassche@acm.org>, nicolas palix <nicolas.palix@imag.fr>, 
	linux-kernel <linux-kernel@vger.kernel.org>, cocci <cocci@inria.fr>, 
	kasan-dev@googlegroups.com
Message-ID: <1805017211.74111.1798492639462.JavaMail.zimbra@inria.fr>
In-Reply-To: <CANpmjNO1-BZMZyUb9w4GmAD6YJ3naqk6wL93ja2NW=bH5LTYMg@mail.gmail.com>
References: <20261123104616.226112-1-elver@google.com> <4f7c329e-d722-427e-8279-14c55fce7d71@acm.org> <CANpmjNP5DqQwUuO5jKOK=KM9njyBNnY5xHbL--QF=r3ZjfRELA@mail.gmail.com> <e19b049b-330b-4cc0-ae9d-1936a44a6979@acm.org> <CANpmjNO1-BZMZyUb9w4GmAD6YJ3naqk6wL93ja2NW=bH5LTYMg@mail.gmail.com>
Subject: Re: [cocci] [PATCH v3] coccinelle: locks: Add must_hold.cocci
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Mailer: Zimbra 10.1.23_GA_4906 (ZimbraWebClient - FF162 (Linux)/10.1.23_GA_4906)
X-Zimbra-Message-Verification: hash=SHA256;guid=YjViNmNjMjY0MjE1ZGY4ZWMyMmI3MmQ1MmQxNDRjNDU3NDBlZjIwYjllZjZjYmNjMGVjNTc4YmViMjU2OTg4Mw==
Thread-Topic: coccinelle: locks: Add must_hold.cocci
Thread-Index: YEZ79wezAevSWtZ43RvbOMfmdkzXWA==

> On Mon, 23 Nov 2026 at 18:08, Bart Van Assche <bvanassche@acm.org> wrote:
> [...]
>> Reviewed-by: Bart Van Assche <bvanassche@acm.org>
>>
>> > Aside, do coccinelle scripts go through a specific tree?
>> > Otherwise, I might just take it through the -kcsan tree.
>>
>> I assume the above question is for Julia?
> 
> Unless there are objections, I will carry this patch through the
> -kcsan tree for the next merge window.

Just as an update, I have received and forwarded a number of reports.  Some people have reported back that all was well with their code.  One person has found a problem.

julia


> 
> Thanks,
> -- Marco

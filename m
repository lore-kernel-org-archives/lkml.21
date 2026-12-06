Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546948;
	b=YoB5noFfar8b5wbd0gjdss+9NVmsvOYB0/A0cQaaPh3JcqvBfTOlfx960i5N5x1I7PtK
	 bHkAnL3Dp4KpNOdDOEQyG3kf9a+y7lKeEAOef4g2HI0YwKVWlaRFxfGtRAvJ13cjdCUPc
	 pZj7nzz3O3uKZCKlst1xzk7VJP2FvHomuJPpSE2rDBsLCewAgVDUkzxEar1Bc5/RSQfDs
	 JebsY90yFcem9dpGtV/+mPCFy6EqG/0M+aC+6NvrETIKhN3sr2BksTTSouvDru40pwscK
	 m9sKw4eVg4Mswdx+lSzma1RT9XBPVv9UFaERqwqz1+bVdK+h/+Z8/ZCVhxvqe+d/b/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546948;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JF465L5oPCI7bTS5m5Ro/xJTI6Zr3p90UTjTFY05q7o=;
	b=Obo6IWO/NMSd5hHrsDWkwLO6akjO2E4BRR+o17wf6GlB5OzPJtDsLFPbWS2h6CtMt0Cq
	 Iae5u67qUKtZngKuzhw+I6QTtFc8/KihdHRx6goD6HIGfZj1O5LC7YlMUhju8Opst5qIV
	 9Kv5iYQhREuT/NSO/UV5GMLR4mlL37ToU/8hT9v/fK3mpXbtnOq8qj+F96Rnv+ityXb83
	 Fx8o9FAIDkxlwsCJmD/SWxv5yXRAJuXvZWmfrYhnejIKTHaRyJzsoMQg46p0s5CzNaQxK
	 qGZ39UUTObzjiq2NCLpLG8R7KjOkprHd8II9Pj+IN5ftDaX1kftbEUXrVwWAcl8JLrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X+87gHuc;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF6E606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X+87gHuc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796546942; bh=JF465L5oPCI7bTS5m5Ro/xJTI6Zr3p90UTjTFY05q7o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X+87gHuc5RO9zMgSDYnvWW/yjZt1CgfDgOUiQcni6TdMzg2jnoY+EdDrpEyElRMLe
	 qxdx7+foQ86QFBzWqnCZfe2l5Ts3HRTV9M86X4vxUHQ49s9FO9tkOvNII4AE8X8x58
	 xbZqj2fi+YQxzojtsa9hj2dq8x0zuQatqterpyPg=
Received: from [192.168.4.118] ([180.173.165.54])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id C4039EEA; Sun, 06 Dec 2026 16:49:00 +0800
X-QQ-mid: xmsmtpt1796546940thwcybrhv
Message-ID: <tencent_D1C7D789B41EC050D5E659830BB4D4EEE907@qq.com>
X-QQ-XMAILINFO: M2dBUVw0X9hnucn/nl3eVVsERV+Xt/3peggk45srvR7/dAWLPRHwXaegNu6g7C
	 kvVev8qlV0l0OMjIVwefBlHJHAi1tzDpjy4CWzzYxbwY2WvbIhTnRmX6NL+pJCGteICgZGSdkJbT
	 y7U26iz+aSo/zfDuyikkFbtxkjQTParu8k2/Sd1+N1pkLcNMMHt4ob0RCgJaIRu+nEAB4OG6QrcK
	 6zZ0UzKtvZZay+vs00uEEabyoIhH40hhvdTi8UUD6qR66ZfRRezP1OHkPs9sOmNJw8sJX0O/L/9g
	 2hIlovDxG3gBkBCNT8h++09PiJCwjvHAd7zKMe/NiViNIIq3632VtGPhVG2r2SQsYF/j0m5UFlAS
	 t3Ei3RHBRiG0NmT21jzVnX4p5Qz8qQW9cpm0nlLPmehKI5W9KT804Y3tVhHd4Q9KVuBjZBhBnvKc
	 U7CJiOm/iOeyrhJScyrAALgu8z8KicguUznA3bFtR1wcXhoMx4F9Apo+8dwxTmPedTnnF3HFxIRU
	 xLfHywd2AUeUogPbX8G769WFPp9BCOkyFXGNzX29ElcjfBWK8cRtgFVjNAvqVR9IQ63T8QSJVnq+
	 +0aFesq7YkKAsCr9cs0s89Md9mj9KLz2Nxp4IBDLv+hK5QG89hg8CmjHCZZM81IRRTCjC3CO3y4s
	 UW+W7a6VDBM6vW/udtulUXOIyO6AKb2dRd27mC8ELAsiWLK0+NNG0RtAcnrM8O1beU1VMchy4j5t
	 H8PkeB8otzksL/H1SE1Ll6DfK+N31nDS2I6BU2eIlSYXU/yilRy1/h8S6WP3uzlkhhokPw27/DXa
	 fWhCD22pZE1eCV8Py1PT6pzGYKiKqSrx+JnXXXa5t8wQj+Le/lLMLwDbZyihWYXm/d4F5NgJu8gO
	 2APmUn86eNYzWsfCHnMA9GqTelB6+lhbs5Apol5uii4y4jdFWG8ugh4j6dBpvYhFyWk+bOo8WTqS
	 TNiTQEgzseI2tABkCvwmuQK5VHms7IbTeBmbD21KUT/LxdzikHHY9zu1Nv5w4VbGaFv6vjWmZDPE
	 0IcuO92ZG2N8wK52PMXsFGM9Rn4gmVAOyfztdyKurX65zj6UBsjhwkyLxlS1U=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-OQ-MSGID: <587742ec-c10d-464b-8670-56e0aef2294d@qq.com>
Date: Sun, 6 Dec 2026 16:48:59 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
To: Daniel Palmer <daniel@0x0f.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 linux-kernel@vger.kernel.org
References: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
 <CAFr9PX=FkxtxrdO8NojnZ7Qa2QWY2rO0r0msQ3G-4yhgzXb1-A@mail.gmail.com>
Content-Language: en-US
From: Pengji Li <wjjsn@qq.com>
In-Reply-To: <CAFr9PX=FkxtxrdO8NojnZ7Qa2QWY2rO0r0msQ3G-4yhgzXb1-A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/6/2026 10:23 AM, Daniel Palmer wrote:
 > Hi Pengji,
 >
 > I think since this is based on my earlier patch maybe it should have a
 > co-authored tag.
 > But I don't mind either way. I'm just glad to have one less patch in
 > my personal trees that I have to rebase. :)
 > Hi Daniel,

Sure! Thanks for your earlier work on this.

Would you be happy with the following tags in v2?

Co-developed-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Regards,
Pengji Li


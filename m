Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467580;
	b=EvB02W8OOM5tVgBhmxsjKNpxoitL3YA3iQ9YgEIqsfETd2nYRhxK5An06liPaBywg3a8
	 CV+FAJnHOufr2wLRmKdkwdICGag6mLbkeQty+9ipCCHRFzEBcL1z2WKYji7Q27xA/2Drx
	 A8/MB5Tssb/sAu5aTkWLw8vC2fI5K4jLIQYO63IUgNxLADzKRt2ZszIqQ+2VkB9l2yDWS
	 UlMJh60WoPHwnpf0DmJcmerwt3nPffmrGpgf+SALAZy9xP5F5DohAPTAMFjaMgnBLBhup
	 dV15H0FTPxQXVCT9TYhSRJej1J5w3ISY3MKC1mNyz/4gEPhpKPf6x9xz/RmRDw/+raA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467580;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ZdZkhWBMFUBW11Fo1OrNRuaRqKMDZ5X7nP/dDSi0Wk=;
	b=0fBuk8KEeNXYq1+LOBIWmZix4stX8kNsLWFl7J3CYu2kWmMf3fu4N7bUEBBXTfoWqhi/
	 HN4oG36MCDvl8V9MOh9IVtHXGLHQKZF1M3yqszKAo4iF4jQwvcdWb57Rplarv/Rnj4gwo
	 eQBihWoxH6wAM/MphNs4E4Ov7023ZWGG2bqYZOiVl6JHuBewumvo5klgg6wT47nnxd00+
	 38NBOSCVsOvX55BpHj9CcsgUdO+lnjlrp8XSaHMAS8bedAOvGLoXOuxjHh8Z2iKl0ASSJ
	 hJFU1bhbZeZy1szhy2QfDw1m4yGF0+47mbglraX/3Q2Apm4UUuucAYzACpCk3zTeiRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=L12MD2Ba;
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C96E606A31D;
	Thu, 17 Dec 2026 00:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C96E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=L12MD2Ba
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797467569; bh=9ZdZkhWBMFUBW11Fo1OrNRuaRqKMDZ5X7nP/dDSi0Wk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L12MD2Bavbdjh0Ib1B4Ca9IkS7iImLH2f6ko16bGZEsoQDPw7QBAT26aY3lQNp7+R
	 /akyGOKNtC0M0eZ6tUNWWKku+CzTk6W4ViPHXsHN7U3SIfoVejIJ0N+xvz2y5a8bKl
	 hITIiggLZzcmShNZu5PwY5PRq4x75nVOVnR61dGw=
Received: from aosc-gaokun3.lan ([113.200.136.254])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 82F1F635; Thu, 17 Dec 2026 08:32:47 +0800
X-QQ-mid: xmsmtpt1797467567tu2nod2jh
Message-ID: <tencent_9779CE5048D3E2CEBC8B8BE1100F03AAFA09@qq.com>
X-QQ-XMAILINFO: MsXRu/p5kTbfslRr0ggpifGKx5pg7T+GdOaXV9RNq0m52Wu4C1HHMYDIZPWm9M
	 J6UjsYqeDNstEH7UH0B1T1GcX1tBEKd6np0Bm/cJpLB2ZnUatUX+fpF+n5opBBZY4pvKO+YVU/cW
	 ihD+Q9vhWz/M/EwW3XaNCfEcfejpFByksSmLgWYGPC92RpjMSK0XQhBttp8qVMfz+JorJO5EBQAG
	 IsO22A0m3NYqtjC5elchB1iqvDkfA80USnbSqQ78SOs95NUtvnmta1D42qajGV4R6TpQH0eOxoCm
	 OT/YRc4WqONQ1fJud4ao/TEXJKI30U+gr3oVQKr1wg3FnWC/zWSAjgr+utG7AESu9h9XPb6JMOXA
	 WHLEG1Im0relOxvzPXLX7+e8Kl1ipHhFmktFBzJqYuLRFjclgIO3dsHECYWNRRLlqyWIF/YEHx5A
	 VYIEDkHd5PTO+x3EHiQYqInlGUXaYbFuNP+LRXGfVo16n0l+eBlBYE3ts/10MthMp7fCHASKRUG5
	 grFFSUqZuyzad1TbpJAF9UYfFXF68RAEZcfNN9EvM2Ds908Lp+DFSkapKDPYQ65jP/v9jm07bOkH
	 SEfxzYHoJYlsWZT87hfL+K+9ZuZpoSLP3qlWrSsYE/Oqs2XhUvif+XAJIbdjVmuf/BbhRldIXs0i
	 3yNokSq0Dl9jMyZn4SE0qq+IDJKjSLV8TOXSd00cj9HbXhzUGo/46qU+uzligd9rsj9btRC+E5Vj
	 i0iWyJ0mwAlE3+NfrmGujTvFLDV9LlyYitMnxQJKv4u9Geh4UUltQkRgPCMv5ls42Bnnat8y3aSz
	 YzFg8eGboulgKCJQmbFhrsnhRKovkiIxRhlVjPTgXF8VbBxDRQ5G+PL5EiVHzGfZgqaP6eXcZp3P
	 WYC9jcjns76hCQ7ryvcCoXAwY0rURebGCHrB3uq1jHfogF62SFSW4WINITbBprSDydE32bqdqx7C
	 JFIhnGfjaMQl8Mahi2WvCIvtFWsa8WDKgKwYZ1N9er+rlzcf2RzXXOXjc8ldRQAU7ZWGEzu2gRSh
	 Wl/GU1l+MKLEkfxzQ81st0Mnoy/qA=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Gray David <3059305632@qq.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Xilin Wu <sophon@radxa.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: cap SC8280XP CDSP IOVA below 0xf0000000
Date: Thu, 17 Dec 2026 08:32:48 +0800
X-OQ-MSGID: <20261217003249.3501-1-3059305632@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_9324A0BD5FEC4C8F34258EC75BB4F80E7105@qq.com>
References: <tencent_9324A0BD5FEC4C8F34258EC75BB4F80E7105@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi all,

I'd like to withdraw all revisions of this patch. Please drop it
if it's already queued.

I rechecked the logs from 25 boots of Linux 7.4-rc6 on my Huawei
MateBook E Go (SC8280XP) without this patch. On every boot, an
unsigned CDSP user PD was created successfully and SenseVoice
loaded on the Hexagon v68 HTP.

I also changed the DSP shell binary during my original tests.
I didn't isolate that change from the IOVA change, and the logs
from the successful runs don't show the allocated IOVAs. I can't
substantiate my claim that the IOVA cap is required.

I'll revisit this with a controlled test before considering
resubmission.

Sorry for the noise, and thanks for the review!

Best regards,
Gray David


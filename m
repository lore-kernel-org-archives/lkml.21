Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.67.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136595;
	b=h5D+46vTbhFFAjMy6lzPIqkPCVl6l1kwhJOiAnSQnIC/9jC3L09KM7ekhmafwrJd3UGr
	 2QNrOSNNmKF0hiEwpFbDwJ7hGt6WouUe5qE/3TPdNpxebHYUYxK6Fl9xJgiKrOp83XQln
	 A9Hcj9+3GUrdTeSEkNJXU9oDnBXSa5SEaip62tkqU2EJLBUf15YCflWuDUGPQOgxJ4r8G
	 4t335aTA37Bzmpu6WC3oGiPRDgtAEb6BrSAGSRENZrPxPhDErCIPKDBB0pkSZFupPppmA
	 N+sZjbwipyoBcqgiIiSEi8rPyo0x8FYaXV4Li8SGmPtQvAyxPC1T9FLJHnhZBg/rAbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136595;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=0xdSUr8hpBnXLuwJdy+JWKNoZqfzP+rFfDdLkjJGkZQ=;
	b=LTa5gJ/56NjRWls/CjvopEtmN4HbEJvRm0iUmLPZIm+eZE2X1XAyt8fdqr5o4rpQaAdx
	 7tigDQGIqRzqpS+B7de57F2J4LDbdSQEZ8fUU/eVWdGIfo+z2YLjGHnGEJEVmDH/1MmhO
	 ZDL7mp9eJ6NWO+GctUKFTxc7IMVj084U84imlfCLNO9HVSVyw2J0+67Eq47DGhZhdOojw
	 zuyrvuX5pD8ZZLb8q3mFiX3wTr+SACgf07QF3W++/VxBw0TLSJJK/3zuvoh5i8ifpbHWk
	 NjIxoXKXSLnVjIh0VDVig82Ufz6dCypK28tvwjXLZrmyBPYtodIpkDHJvK2DG+NT+Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dxdmail.cc;
	spf=pass smtp.mailfrom=dxdmail.cc;
	dkim=pass header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=NrcLJfIt;
	arc=none smtp.remote-ip=57.103.67.111
Received: from outbound.pv.icloud.com (pv-2006g-snip4-8.eps.apple.com [57.103.67.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA92606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=NrcLJfIt
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-8 (Postfix) with ESMTPS id 8066D18000B5;
	Thu, 24 Dec 2026 18:23:12 +0000 (UTC)
X-ICL-RepId: 01a2a94a-f7df-7519-aee1-705af760fded
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dxdmail.cc; s=sig1; t=1798136594; x=1829672594; bh=0xdSUr8hpBnXLuwJdy+JWKNoZqfzP+rFfDdLkjJGkZQ=; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:x-icloud-hme; b=NrcLJfItO9JhriJ0oWTBnMgGOBNRtQ2IsfOk46ow7yTSClKwhMYjb7roVnYhsk7lSSeii60Gs79AloLBPFSNJLhaqW9CrmgMx5wOgamcS14nLSeS8O/NCUrKFoLjsVPhvOOW0oQKbHEFooZyuWrnGIwME/rBycmJtl0CpHwST1+Rshy6wVI41Z5RaU1Ez7uok5hYmjv2jdVwbmOLlFf13RyW7NcdkjtzjsuvRKaZ0C165I06EqgdfK7iFSPy5XFvlEcgBc90sxy/JiqGVjLCW9G3bE0pYBdIvEU/PJMBQgSb/OMkYBstfIEJfs/yQumiPjm0EmQOYQD92CivWDhIrA==
mail-alias-created-date: 1790174225171
Received: from [192.168.178.181] (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-8 (Postfix) with ESMTPSA id D864818000BA;
	Thu, 24 Dec 2026 18:23:09 +0000 (UTC)
Message-ID: <49b09138-664d-49f7-9f85-53a55c5be6f6@dxdmail.cc>
Date: Thu, 24 Dec 2026 19:23:07 +0100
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
Subject: Re: [PATCH 5/5] Input: s6sy761 - add support for ST FTS1BA90A
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Henrik Rydberg <rydberg@bitmath.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261108-b4-s6sy761-fts1ba90a-v1-0-999b3cfaf82d@dxdmail.cc>
 <20261108-b4-s6sy761-fts1ba90a-v1-5-999b3cfaf82d@dxdmail.cc>
 <482c6c50-3b02-4566-b5d6-0d87d49fc0d4@molgen.mpg.de>
Content-Language: en-US
From: Nizat Mikayilli <nacht@dxdmail.cc>
In-Reply-To: <482c6c50-3b02-4566-b5d6-0d87d49fc0d4@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Nv6YwZELHZZXOGXPOzuCRL-zb3rOgdai
X-Proofpoint-ORIG-GUID: Nv6YwZELHZZXOGXPOzuCRL-zb3rOgdai
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA3MyBTYWx0ZWRfXwQjBDGkEJRJz
 NOVh9thb1jRZnYUAH77NnVlFN3LWueDbBx1dIewSvkAVXjJd8OX36PPvyvuBDsiqrmh/IMN3zBz
 7JIR1qu9sWlJAMwwyYRT+RARzpci/+4=
X-Authority-Info-Out: v=2.4 cv=DdWCOftW c=1 sm=1 tr=0 ts=6b2d6311
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=EYaFdmsEC1CjpenOt5ir:22 a=6laR_-oMeDcjUe7MFTkt:22 a=xdYkeapL8o8q6l5-XXMA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA3MyBTYWx0ZWRfX52D3vbL4xIBg
 MlZF3FZOewYfkjYOrs752/69QNqMnsdafR2A9V3gjyaPXfKT/CqbCPTo9yi+O4EyuOx+9jZ4Aae
 UhIlidJHbcfOXv4+OuHk0DoOaP6eK3VEwh8xcA6ooI9CCL7F0v/PDgg8vQ61BB/a8skBtpukuT4
 31uWZHe3HquL5su+7dop108GX285Rk9mTfTcSeq1NZ6/3HfpTTt0Tg/jse1QSO15Gc08RMWWBrc
 YbDEKYic0uL4u6nlimcDKTAQkpGaDfJW0rlmWHE92NGE5fDho9srej4lQIVih/WHf4cbKeD+5Co
 O4N7L/C2rJ7BjBTrXs19p+Rz2oXMB79OtNYZt0Oj04uOz/ZAHTIEFeCPui8vUE=
X-JNJ: AAAAAAABNiQY8z1Zf6+19ZOPejMvMBawHLb6xxSb6m2f6+uvzO7PtuaPwnEa/n6+/dUlfP
 MFE/GX3Oohrvn4iNVL9Ji0kJ7s+L3F2O+uPF6GhfHT0+eSfRgFe7sYEedkNVOs0MdaRq9/
 R/mnXfVRDf5vwMu1Yu6PtUIz7SR3Mmvb2aYMOMWR/mat8G968A+PkUnrfxPz/NtM0Lb46d
 tjZIimip8FtHlY0Xw4fdTQqI8QAVsVwl8cJD01/CRCPDAhmTyK9a7zMemeMnAcnFRdueD+
 mCbimcbqC7kkfHyRIAQ/MfCoyJwRErRaaXpwPlbbTNHosR58UvPmy2Hn/XfCI8tu/XyexQ
 YuEni0w5JnA4x82ecgKJ+mQT0si1ugy1z66OfY3aiYWEzHDbzJwbS9w2xVLN2zsTXY6C65
 hQLTIndhVp/rfHcKHm+J+Da/UP9cCCmL7+W3VMpohsC9xSkMOg7K628t57Qf7wLf7yhsrJ
 WNCR05ISvvFmpArllVPPYGdqY/HWPCWlYmgyQVzCaeV+WQWMClE5twzWOQEOUiktuu5uh7
 YZEz/XUNXcPGdYdphDqim1jy67ovJHn2CC4NKcWB+OQ+VePKnFXgNoFBMsR+Tk1ij91lUI
 HRJLCl15PGOmRSBiBpvBibNbL4ZIuC0aYOcaRnNzY82z3rqdnLZzRnORjZsy8rDeBejjZF
 KRxvG4jdhZ6mcOkLbQvhUJnBryVzpoKWHaRZRxsPNS0ogXvCpIUvv+AVTNOF2V1mOpCUOd
 fkCe+3LYTE50RxIi4KXovcQPDsRQlwYiu9APruZlyucXDTNTyzQMqBJLEMLK47tHR9R160
 wXWIAJ/FsD7EgnVVhDZRAZojHNK08n/BUonGgHJHjKUusNeFUwftp0GEcvgFVgcQL55kXK
 HnmmOoVD3DAlkqxGYVy4hLq6RbQLDNSp45veUOcBfSz+Pv9jm35m/7L6v1kNKrf4HH3YSa
 zDB6gUWgBD8JNuXCwyS11uDbvOYBYYApP7ij3Y27izOIJmfTrpafpHCBaVEVIgLF1AAqK9
 6YgCAuECPNrOBvwYDIRXrKR5eBYoslAwDfOMFZ8S9VgM7TZARx8XC87U1bRuYgVGgi+QH9
 MRHlNpGBZ12lI+B3lSuSOlakSDq2v1+YG3MHC+ct7GN6JFDYHSFqp2G19Wg318hhYcZqqF
 m5UZyezq42iUC9itv7CiyCXAnlRHLI4YwT6Q1PHrOVvpOrouEBxPZcuZSteZEOi49dYJGW
 shWxmdWLByY1b86w/D0a1y1xPEB+VAxO//3ZAlHfH77MvFrmidm53fvoXHL6pxdFNSASei
 NNoxbC1ymVsSwbnsIiuRJ7AlbpOOFOkF8saxUd4hswKkCq

Hi Paul,

Sorry, my last two mails only went to you, so here it is again for the list.

> Could you check on the Tab S9 what a 16-byte READ_ONE_EVENT returns when
> two events are queued (for example right after enabling the scan), and
> what 0x24 reads?

I got f3 c2 00 00 00 00 00 1f and then only zeros, with 31 more events
waiting. So it's 16 bytes on the Tab S9, same as in Samsung's driver.

0x24 is 01 24 00 20 18 26 26 02 00.

I'd go with a second compatible for the SM-T510 then. You can send that on
top of v3 if you like.

Best regards,
Nizat

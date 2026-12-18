Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624738;
	b=0GrWzmP3RACG5MYsn+u4ppFmvZB6XLvavN5HnzMmbpz/g8kfAIYbhfeMoql3+AcFbJOc
	 2bThpxIwbyZ/Lewfn+srMD0/yVT0szey1EABRuU7fumHQJ/K9d3xEOlheVqLkYoB0KsS4
	 C/GkIhM5DchSd3p7j+yQreHiPtiNzmPnVqths0HiPHOA6/y4j/fl2ff2dds0bsjo1e6px
	 1B44JHAjRLTYgu4/IRcfjE0bX1kMbluaLJplHFelXRMv5d/qkjEcXNjbh0VYF97BfP7ZS
	 0wkR+dKPrUrVHlB0quk8Gpy/1ONYd/tCobfTdzhiFD1pfXBWk00jIb6FWWN+QRYrTmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624738;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=p/5CWtZYp5qGWs20z0IcLLruDpKbSWyhW4Y78+E89Ro=;
	b=C2UQtUGagsRG70JLFQG2Y7r3MaOaq+bj0CLfLmAES22/kRTudWvroxdoW6N2sLI6T665
	 PGNSW1uySTcKFNBwNPA1KhFTboUxhIWNr1xrS5GUcWpemZfPBMzMEWkZvAiyypqUrsYRh
	 pag3l49kZ71QjKYfAuLNMdp8DbaQeIw0bLq1kmUHPm0Em5NNWUwvproPWtObzH/49F3pr
	 JpJHCWvz6C/ugpV6n1m+I7id9eMr27dX/Py6ifG0FTgzxjqQM63rEAISi67P53gGdRczI
	 CfY3WcL1U3Pt/lHkLl28+vq8OSrCbKzIAhDezNk1IfF5evmArOqM6zYB2A6H7uKvYZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QoddiL3K;
	arc=none smtp.remote-ip=209.85.128.227
Received: from mail-yw1-f227.google.com (mail-yw1-f227.google.com [209.85.128.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B188C606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B188C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QoddiL3K
Received: by mail-yw1-f227.google.com with SMTP id 00721157ae682-8b7d5547177so22911507b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:12:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624737; x=1798229537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/5CWtZYp5qGWs20z0IcLLruDpKbSWyhW4Y78+E89Ro=;
        b=srRcjR9xyq/fBZt54pbEtMz/+DUhTZa2PHZ7Oh0+rnDnQPOHYKtbiaj5kiQ8pLiGhZ
         ebyrA1G7+JziEHo6RFF5aRc0mktEsvBqV56qDVK1kyQ3M6NLctr2xbG37/7GrpGPawoG
         3mtxIV0VrQYrlkqHCoPMDsUKIeHS9QodNOKsKc/bE9ZdTq66S2EeS/eQwExlOzdmejvj
         ESFdJe0ncOzDruyzS2hzPBmpfTIDzSA91B0YwWtziiJisz6+eIqT2t+3juu/P1lKyjhe
         XaDzOWT/mXJOp17E0/F4FRxDVZuJax4UeKjmRhMmrC7ldusUWJJArBENvf19BS2rOXtr
         8t3g==
X-Forwarded-Encrypted: i=1; AL+hErHUiMg6EQJvble2+sChqHrcreOy7xiQ9UEVRFPRq1JTxFgFMXcWfLBIWeSpKu0kGcdL2hOMuXyRHp5+384=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/Po7giRzM/zrV90Ei3+rRqlGVlCT+r/ZFCV+QHTUpNmVxZ1Hn
	1DHTRUuiZDiKALjtS5GesmGkGj2KdJui1VJ2RyQWk1Q1QCTSXTO/mYcEZAdsaFi9E+H0Yg+M2uI
	t/OgPZLQMMcR2HVQG7CTHEZhwlDSc9k7Q7fV+3RqVfIKIeR2WMDMmzHCwNQeTfXH6gUjXnc3/WO
	XwKn8ArksNxkG5CbaamysCqcFtJimIq/+nXsZQY6nYJdT+lir0kOIXYZik2IMLnNfKIK8OE00I6
	sOYeXiMF0ABmMG3E+UqI8YaPQ==
X-Gm-Gg: AZFdTZf5/lqpEiDS8WbZjyYHnI7shazPS+aU8f4vRoCxvlup6Bn4g9j9S4dHdW+oR6B
	j6ZZ1KarZEARsi0ddObrrmrUGHLJ1gzU86aA6FAx45dJtLF6NavQvwknpNwk2Dg8Y9PY0e9em0T
	gnC9OnZoTr5W3gPj6uC4mgLLiF21bPHMA7Fx1NGYTaojuGln68B4OFbaUnoAItJ/lTnTRhgsajE
	emVf/o9EU2O3QYGuR3yZy06lqch3YH6fVWvCsrgDl077L07uBV96XtyMRh80kszgIE/0a9VTuvv
	qaqjQiz2658+3WiXZ/UJJIsZD7brx8QD/R0LaKl+hTDUiVfxH3Y/eDCmM19JTp7Yb9pToarziZu
	8ekeQhs1qmRehQLhC0kuZq1ErBr1UIx4jjhDGWvcsB4crgpWe0JEycYK6141FWewoyL5p3gMGkV
	SUNKzTL0JsrQOErBbGmU1iQSaSNsuzrUg4TuP1YRxKbIKgatChTQ==
X-Received: by 2002:a05:690c:4ca1:b0:8b3:59dd:11bb with SMTP id 00721157ae682-8b7d89b4f3fmr25829907b3.32.1797624736685;
        Fri, 18 Dec 2026 12:12:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7d7acf0e7sm1403297b3.41.2026.12.18.12.12.16
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-944138ed63fso385452185a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624736; x=1798229536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/5CWtZYp5qGWs20z0IcLLruDpKbSWyhW4Y78+E89Ro=;
        b=QoddiL3KmEBKKbS4daOEwD6S6KuTFU0WIdVuGi707J+S4AyjdW4BrAZBuv1KQGjRLA
         5K2xklfGrMSC88FBOWj1a0iECaihkN5agPEUlnIThSwAhSExbqjyL9D/DxD8elUlXc6z
         QnB2wayJVXogxe7g4OYHTNm3OkrICb+8j1irU=
X-Forwarded-Encrypted: i=1; AL+hErGZISLjj+pbrvgbeeun4pthlpNSl7L/6gHazy8ooHhg8SNNZZRSEQ9++ZyiexfknapsXonPv0+Q2XNTSkg=@vger.kernel.org
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr1216752085a.57.1797624735958;
        Fri, 18 Dec 2026 12:12:15 -0800 (PST)
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr1216747085a.57.1797624735529;
        Fri, 18 Dec 2026 12:12:15 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ec831efsm733075585a.33.2026.12.18.12.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:15 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH] wifi: brcmfmac: avoid WARN on unexpected PNO result metadata
Date: Fri, 18 Dec 2026 21:12:12 +0100
Message-ID: <20261218201212.2234198-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205164939.4080-1-25031212351@stu.xidian.edu.cn>
References: <20261205164939.4080-1-25031212351@stu.xidian.edu.cn>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Sun, 06 Dec 2026 00:49:39 +0800, YuanZhe Liu wrote:
> Handle these cases the way other invalid firmware data is handled in this
> driver (see brcmf_inform_bss()): report a partial result through the scan
> debug channel and reject an unsupported result version with bphy_err()
> instead of warning.

[...]

> Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> ---
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    | 21 ++++++++++++++-----
>  1 file changed, 16 insertions(+), 5 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend

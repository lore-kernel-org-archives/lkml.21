Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567312;
	b=jpSWDhp4bAx5Lo0dkIJd+1i5aq59Xm7DWGPtuAGFBYPfLin9Gbz3wARoP2DO+o+hhetX
	 kDO4dWX1XX5T02BcRNxmuX+1mCGpMP1GKMRsRBi2reYDSkTC6wpWLcU1+21TURrUSbPFq
	 DQ50ufIHaukuoHoKSqU1l+hhnnZvJ6Jkx4hRjVyqwbBd/S+nx7K8Y+dOv2Fq8vbZtpHv9
	 w4zjF67UhNMEp6EJhBAvCC/3Kq5nmTvZudmS8zRA27pNHwMk5O/hVczdoqAuKYXfs3mVn
	 E8fr8HbB/TMfN5Ph8DMRVwb3NKLqXFRCsLHLpb1CifoedzbN51lmy5fgxJco8TqIHTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567312;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8gCpvIPYztlPo6iWjHC0GLbrVeN61/TqP3R3pSI2Ppo=;
	b=AIJv3GgQDdMtcmN9pes0lLeZ2z3mxbWHZRbCUB0Pqa/U04hxsIdEUU2LqKEb0oKzmEOE
	 wRSoB6+yZttlJ2HKWHf5R+e+b0Uwtj9gMqWMhuo4vOys+Bu5eFAL4eju9G9NFoXPalGW7
	 u1Thn4/wpnEySJOdp4n8khmSiX96IVUZMAKKAdv1LlrFiB2Jhloy9tjULYvthmFW3fh9r
	 F23yNF/gzIJT+cfJThzcvOT3A5mXxxb79L0tfHdC/MOVS/OmqP9joiURh/Gq+ERqjd1jm
	 SnDbi6sVaOd+sf8uafj/na4Hr4XHyTUfe21NzRqjtL4mVNKRz8LcoRxX4sTghZ3wz4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=DTa4e2UD;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54AB0606A31F;
	Sun,  6 Dec 2026 14:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=DTa4e2UD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=DTa4e2UD0367EgkLgi5qUVByNerEtYd2M9uOooHniK07SOL9ufoie6+nQLo5DUfLkd9Hd3l8RfmOO
	 aoNOzS8R1YyKXwmDdefQ6u1/Ibcr0tnntLMprrPUDNkeClGJpjcajqtH0UFilwetLZB6GDQTlzZAjw
	 1lsu2hMKr31yrjKs=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b157103ee6-edfb9;
	Sun, 06 Dec 2026 22:28:22 +0800 (CST)
X-RM-TRANSID:2ee26b157103ee6-edfb9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b157104cd2-d85bb;
	Sun, 06 Dec 2026 22:28:22 +0800 (CST)
X-RM-TRANSID:2ee16b157104cd2-d85bb
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/octeon: enlarge the L2C error message buffer
Date: Sun,  6 Dec 2026 22:28:21 +0800
Message-ID: <20261206142821.101-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261205220020.GCaxSJdPF6fAxai7YF@fat_crate.local>
References: <20261205220020.GCaxSJdPF6fAxai7YF@fat_crate.local>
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

Hi Boris, Thomas,

On Sat, Dec 05, 2026 at 02:00:20PM -0800, Borislav Petkov wrote:
> Btw, I'm still open about fixing this buffer thing properly if it is
> actually a problem but not based on some heuristic only.

You are right, and after checking the field widths I do not think this is
a real problem.  buf1 is built with

  snprintf(buf1, sizeof(buf1), "type:%d, syn:0x%x, way:%d", ...)

and the fields are

  type:   2 bits  -> 1 digit
  syn:   10 bits  -> "0x3ff", 3 hex digits
  wayidx:18 bits  -> 6 digits

so the longest possible buf1 is

  "type:3, syn:0x3ff, way:262143"    (29 characters)

The longest prefix used for buf2 is "Tag Single bit error (corrected):"
at 32 characters, so buf2 tops out at 62 bytes and the 80 byte array is
enough.  gcc derived its 97 bytes from the size of buf1 (63 characters),
not from what that format can actually produce.

Please drop the patch; sorry for the noise.  I will be more careful with
-Wformat-truncation reports where the source buffer cannot be reached at
its full length.

The DIMM label patch is the same class of report, so I will not insist on
growing the buffer there either - I will follow whatever you prefer.

Thanks,
Aibing



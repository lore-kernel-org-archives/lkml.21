Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309664;
	b=Hjbkqgca3a3OTbz4WFF2R7B7/pcpUDyparU7jUlGYRpiFaO6qL1JfoDC7eNA2pQ5T9PM
	 VluVoziViiaO/9jVqCfKyBukxrQDORwV0vaOrtS292mSzrYlSLTy32Yd/bnie51bUKt1O
	 dBH4/bBu19eesfjm/ljCzYK39JLlb3/d82f8uoxlNkPxXkci+K+qhhRl2mxChn2BWJ1wh
	 Ftu6XHillAhZhD/+b9Xr+V+QrGz8XLC4L6G2YJlg+taPHQdhDs+c67a/lMq0gafJy5e24
	 aoD7y4GKwQBZCdD7hI+xXEraNunvrG0O+D5ZerF16q3W00frahvhFmquVxAhFhrwzqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309664;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=luZP97OjilzG6eAv31owiys4W3R1iFNRXDy8jEI8FSs=;
	b=zB4xcIsFIlsmqV/9yjrBggytw3Oa2cfDDI2alNIez0whx7fh6kDS4S49iYU5vUUwO8+o
	 tMZdeNkBmU782QDVwq0VOm9A+ga3DrZJK40JKa4C/rqHi0hpBNF66BJBr65uZj35kewEx
	 vxKpWMRPbN54DBIkMHWV8nDCeX+/OtCWWP4UXIedazcpf4+gJtasfGJJ+hP402v1KX12I
	 niEwgp3JQ24Ym/gfUgKwrasscOJ2xVOtO21bnjTEe8hzuiI2KOUWYFpdow4QvIciIX+0R
	 kgMaoiboAhytIXhv3THVrJiwvFTAlWXLOTRz3oqr0f8f66XKvqrYy8ZRh4U4TW0ugeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=JSdwjrxL;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60F14606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=JSdwjrxL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=JSdwjrxLIBmqsEM9mAb520XTI0KYE9fzI6BbbxnYkEwplH9rM1lASJojPNP5N0ocqqXSYLKA56k4T
	 +ODOOg8RiFF7p3puOa8nbqtm3AtTKBDzsVpS+IQCbcWQvqZzECI2vnHfN3oOvFQ45yRc9MaMXjt64R
	 5dtAGw0JUeQmmB8k=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b20c4c9297-cf5ca;
	Tue, 15 Dec 2026 12:40:54 +0800 (CST)
X-RM-TRANSID:2ee66b20c4c9297-cf5ca
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[10.55.1.72])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b20c4d39f0-49ec9;
	Tue, 15 Dec 2026 12:40:54 +0800 (CST)
X-RM-TRANSID:2ee76b20c4d39f0-49ec9
From: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
To: Mikulas Patocka <mpatocka@redhat.com>
Cc: tongzhiwei@cmss.chinamobile.com,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Zheng Gu <cengku@gmail.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dm-pcache: fix use-after-free of cache segments on teardown
Date: Tue, 15 Dec 2026 12:38:28 +0800
Message-ID: <20261215043831.1065-2-tongzhiwei@cmss.chinamobile.com>
X-Mailer: git-send-email 2.45.0.windows.1
In-Reply-To: <267d1742-767a-fa5c-f6db-d27b8547d486@redhat.com>
References: <20261127032934.484-1-tongzhiwei@cmss.chinamobile.com> <267d1742-767a-fa5c-f6db-d27b8547d486@redhat.com>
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

Hi Mikulas,

Thank you for the review and the cleanup.
I duplicated the static function to avoid widening
what cache.c exports, but I agree with your version.

One minor request (feel free to disregard it if it is too late):
could you drop the "NOTE: this fix is found by LLM but reviewed by
human." line from the commit message?  That kind of note belongs
below the '---' line rather than in the permanent message, and the
LLM-claim is already on record in the list archive.

tongzhiwei



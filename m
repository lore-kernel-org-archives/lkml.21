Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469539;
	b=Uglg7P5QqRZDrCGdR8tIY+sZjJp+hl9qhkULIhKtZgJImv1xf3XDPAx802KQcvK0cX1k
	 9r8Ln7ADWGPkBGe0ujpD/zXc61cS2KfqfyFirrICyXlKgKv8fLo7obXPt0VsrPaND+4bG
	 MK9xTZlUlEHmu5vG0vSYQtRPQwuOg5S0pIFLDz7iue+7xYOhOAa/7fTIxVDiNNp7pBBZH
	 kS3ECshsF7YfmfxfoKsEc0R6QCUgEgGoNEm7hW4r4Scgns09zGv7YRGsimOK8IPAhs4m8
	 2sNJw1kxAJps2Nz8lY54HqQkWHq8eL6PCG1Ns9CM0anztCreVW90q88zZry4ZpqJ5yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QNuzLu02EMw3c4wQHpiMWQu0tpSIoeou+uM+QI+2NMM=;
	b=YnUpGuKNG0QUtoCHv7tddzHb3pLS8Fj8PLPS+TRwfZ1gWyHVNRTnava9YtdvE4pbRKsK
	 +h8TFDIyraXq1s9WLsuha4zLOl5WwqoW8TgmhdcSJ3lWZMCuG0TtPez0DrA/a7MBLYajN
	 fpWIZZdAVjX4jpgHhZEJYPJOMBi7dYkJNQFdXV1SIpUb8UDb11kH8vtR5HN/N2PvjPBL9
	 piw0g6C9rT4s81TViEGbbQZfPKo9xyQ+mwGUqq8SNO2tcJSdZ2ICxc3JiaOTEOyXUFAMS
	 ljhsAXKNFPTVmXkfBMMc7oxEO6vItSiRhth06MSr7uVP19grBDL+RtXQmT0e2BSjAEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0eamozQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94610606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94610606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0eamozQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so3214381eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 03:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469538; x=1797074338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNuzLu02EMw3c4wQHpiMWQu0tpSIoeou+uM+QI+2NMM=;
        b=M0eamozQXtRslmZJEo92RpYW835h6EYcvfMJye2bmDb0VS1pJ8Ho+Bghb71WHtrQbs
         fHYImsnxKkDFPS4xPN2dJ4lQKyYVQH3e7vbgBJ4kDmCfcRJN9FthAeUpCC8vdOmVc1iC
         JkvrZ8EDB+VS57FNujFYpuvx5X4utPTDFYEV/S/NatMBF+4LES+W8m99l6Hly/A5325e
         D4+7/I5iaGK2ADFkCzwP3ugJpwX0SlhMna+Jzz4NqxfMxl75Gw2tQKGwjGY7sbExCB0x
         GZUJW/54GLqB3lWrHhU4RYZ5lzSfdvhCyLEe5WiQHZdEbUue9MaK3Tkeb5n0WEStJU5l
         fSgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469538; x=1797074338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNuzLu02EMw3c4wQHpiMWQu0tpSIoeou+uM+QI+2NMM=;
        b=yOE14LCBDl56gm/6WQ5Ia0CRpf6Yn6TwUH26gkxlqmcnEkfKI1Mvslf00uusB/gJzI
         slMdjSbCGgXuX6PP7siUiVrX7/SCNrfOxrHxY2wz4a/Ulqw8dRN5tPSJTlt/VNgNy3o9
         0Z8qE9XxoUtyv+KGbBqlA84NZhIwQ5u+N0SmfTF5dogZeido+V88tviM7EtzpcTkgI03
         TYVVV+GSOUlKqOXxH+sv53Xp59/TELTOhOYvokfMiFZLlzmiSLAdZLwHDku7of5g2pge
         9kO2+lGDeNedEczPpDbhFi8AHHEiUg+QkKFDP3B5U9wSH0Jc8kDgu+EQf/ybYYtY8iNy
         zS5Q==
X-Forwarded-Encrypted: i=1; AL+hErGJK2bf4Tu7jlUD7KuJJL++ZLdkLcFKiG6nVTLcPVxmtl/OWQRvh2UddHl3HlaCzUWGoB/RmJb2OwhbJl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoo9N7GA7lU7MebuW6JfpR0hG8PDyf89yG7oPq6I9QEVMPv/Kh
	Sq8IGEzyva7xwvFhjROKxm4RGN/KCdx4Vyms6m69Es/8XPdhhUswxCl7
X-Gm-Gg: AZFdTZcWWdOZyZs+ZCfjDnmiF368lHicgIkRSvKIuhZMhnLFUeM3Jrm2MGgL0taVEu4
	iGPmhU5yN0tKtpbdTY5UQcEF2TPmFWI0O4rRfMJxUxyxG1qNWlzNlV5xPDEdCOW5cB3z4+44dKB
	z+uO7AAimnashFJ0Ni9whfMlEen3jUYUU+G+bT30VHhlJWgwP4xh9HzH1uj4E9R4qZy3nnVd+Tl
	NFCMYCysdrbnavjeaXFcLGHdpoaPw//jh9N3n1XAH/ZgOL72GB6faztZvsTScPx1OvHBbp7em7W
	3DPENMwJLttUoGIlN6fJWi6Jq0tu9b70dw58lvt8SpaomVFYeyN25jZY18MK5vQqyuKzLomRka6
	yXxzP5sX2x66KcHDxmGjL2yKm7wD7opwxsMDkCOX45cmgpmkQdcpzbhE8pgto3x3QfHYOUiRfq9
	8DcyyHU7N7KpiqjJ+U3itJny4KuJiISsKImTpmeDxRXrzemhLqo5Ot5hGzBe+hiirz4P5iFB67C
	EZq1dODxDgf1hs4uJg0u4yfUo+VOM9m+Hnmi19Nvom30kBt23bGigYBbnTi0Tb1WW1DqVfNZKX1
	DfleEbgtWO4DP5zSOfomB1kNMfrKmjiRKy/Y/RaHedUQpGuzW1MkdtNR9dxf
X-Received: by 2002:a05:7301:18a3:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38751fc8c73mr5322143eec.1.1796469538499;
        Sat, 05 Dec 2026 03:18:58 -0800 (PST)
Received: from bridge.. ([2804:14d:ba6b:8339:2f1e:1a08:a5a5:e2a8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm18148267eec.20.2026.12.05.03.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:18:58 -0800 (PST)
From: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
To: brauner@kernel.org,
	almaz.alexandrovich@paragon-software.com
Cc: 847807867@qq.com,
	ernest.borowski.git@proton.me,
	yun.zhou@windriver.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+5c0ed4f2974a8b100ed4@syzkaller.appspotmail.com,
	Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
Subject: Re: [PATCH v3] fs/ntfs3: fix double ni_unlock() in ntfs_readdir()
Date: Sat,  5 Dec 2026 08:18:33 -0300
Message-ID: <20261205111833.54526-1-christian.aurichzm@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
References: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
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

Shuai Liu wrote:
> v1 [1] and v2 [2] of this patch received no maintainer response while
> the bug kept crashing; re-sending unchanged as v3 on behalf of the
> original author, with the syzbot report tags added.

Thanks Shuai for resending, and Ernest for testing.

Christian, there's been no word from Konstantin on any version since
October, and this is a 7.4 regression that syzbot keeps hitting. Could
you take it through vfs.fixes?

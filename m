Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032252;
	b=fHlaw2ZsAD6aEZ63o2T3NeWQ5wLWQ5m1mMR8h4Q5585nXOumgBKXCtb765NFQqmIAXxe
	 JTUi7LS4bChB8+h/vEo78K+UOGKgCHeSRHb9zfvN1wrYLyyNXQ4Vh/aK6ktJ9um7tdWaK
	 nA9g7FbOQ06JC9fbetqXFQHlcp2PugibsX6/Ycbyu0D/3/IQoFpA6+285edUacxeXKn40
	 d7B9yhCb/YJwwZKi+Ef2mDPVNinxJHJUEpuoJcXXyFFi3oqkZMZo2UTdFJXzhpakxlDWP
	 HckWwklzclYVct1fYh1ZlQGhAzg/6F5V8hHurbxQ8ihzNidHocrfkx/iPKE1mrll0jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
	b=zEBBSmeTxHNwPztq0xTR+yMIiEzEZwEMgLG3vWRZm7zKb3IPkiadch5CjagejFiV8Pva
	 Xf7bahhvv6zw1pYEk9zrgc7CYzErCMkfP0zhb2DynNU/Q8MYg+7lrmkKEvzOmcrv7GRyE
	 tXdSGOogbcuMAUUYQD86AX/o4TkPvcNFHXlIc/1XnUCXY5JDwN6MioXbwlMAyauagVoBf
	 X970tCWS7rvYGsEGy3KCxS0Z3hSzbG32vgxwya8/J3K0TIqSCEKEC4Lil8CL68p16vDp6
	 yTZVOMSWnakcENxLYsMerhgPlcKhLgTtrXp68mR0LLjep6youx1NcGxpZlHloeDbiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvsT7Tcu;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2888606A6B9
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2888606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvsT7Tcu
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso13835845eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032251; x=1796637051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=nvsT7TcuGaEwNeeJkgt2stoPae8Rl/+Nw5kHVNuZoPhoHI+8wJRh+CNbLUePajuLk+
         V5LRnvNjZUw/HMpFS3RzI/XuAYVY8s1HM7Dj8yh/ql4FQ5sOrmG5+lMAAezgwsANiQYL
         CzLQeP80EmGlHtAKQFBgK1H/dWn0diF/2cu2akghmjQlOYx6B1JxrjvBUPbfLQfsJYMm
         V8WzHT3PmcmxtmWc+iZ9VKjK3U0ug7vswFByyCHq41nnGWhLmSbR1/C305PZtnc392Aa
         2X4rkeSWNe5uy2JeBl3xDdtY0MRnAQolD+Y3MIV+9INCHfb11cmWWmHkNDYk+69jvLa/
         Bkog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032251; x=1796637051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=CwJnZyz6BmYBn13/23s4/EVP9FIXt1ZiHHiu0TA7TpfnUbEOPDMjATt7E/YE0gz/zp
         gsUUrj0a6Afj6720YJttx9Rod2VSflg114+KmRnph6fDw3E+rOnHNSUFAcOPi69ohOFm
         yVhxyOu7hLOrI2PQi+KJ9pWVZzr2hBGQrKLHA+Tf1rkbMQYchZ3rjdQmQAZXaF30h6sF
         FOg4hUT0GUtN0IT3OVBAfUa8B5DSoKRsaqUedGFkg1eNq93Lidspgs3XKdMEvq1MvVsO
         DqHiXhyf8PGNnVyYsQSdRe8YLPLfSucGj/VaacYPhlCiIiOyHPYR34ZuCuzEyJEDU/cm
         eIyQ==
X-Forwarded-Encrypted: i=1; AL+hErETv519kak4C3F1wcuWx1A0c2cfA4jcDgbgHtRH26O+B3QeqQaa7ITX0+yPFbgtSaChYH8RhG9NbYD4hyw=@vger.kernel.org
X-Gm-Message-State: APuU4Z94kT1tbjfIHY0F5xcSExznklW0bwSS//MyqVi48TIy4CzbPzqH
	cN+tQCPEgxq+CumUTGCVYmG6JXP5xQILhxtfoYsUaRWcb0SrNUVCgSY=
X-Gm-Gg: AZFdTZfRXXdSUjjR6QtS7THSSLLDeIZwEI6+vljDUGeC41mm0brXRK507aMGckRhZcx
	9ZStwmTff6WE4njSk8ZFVFJS2/IpTk98G4cQW7iJgXdY8aAcCN2IoLOeguwLQuD6OYqZCTuMdfn
	Xag4qY5/BMry7VVWmglVUCtPu0X/QkWDnmmjSAXP2xC1w7uP38oPbClwM4GUdKEHG5goORvgZ+G
	sh+GVs5F80/8LU6voeKCQijDRc5hrLodGrDHFraRjSFOtXSf+P4FBEjfNmleoi5NjgAhKexHKpY
	+jpSLGvgtDa3P8MXV+pCkoZbWBs8e7xlazvVwNQFxJG7uzXB2d9t7BLl37fwY4V0gb7iA8MZiKe
	G5U4TUgTNpif4Iao8hZHSY0dkMibbxNjJBYPJX6dGzhKSrLZe6k0lvb5jjqlzrwNmmMnJ3bbtEk
	tqcc6Q4loCwDIOou0P+b2FYQC6zhDMT1iSgSB9hez1O1hWCu1arl5aZGiCVi8v17SGCERVQ5yog
	EEAp0qbIhsOXyfnJQenuqHSCkBaQ5rtPpW7+EKo4i1hhwkJY+wDfY/zXa31P4LE9utE9KdWVfz3
	fTSehOTs1/LDTECOpKQ2f9K+yh8v/jZekLQmQm4f+wkneOhWnhXvVLdai+WIHMTb
X-Received: by 2002:a05:7300:ce11:b0:361:167c:2364 with SMTP id 5a478bee46e88-3856f148c9emr34495936eec.8.1796032250725;
        Mon, 30 Nov 2026 01:50:50 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.64.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm41157859eec.2.2026.11.30.01.50.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:50:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: atharvatiwarilinuxdev@gmail.com
Cc: gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usb: acpi: Get correct location data for Apple macs
Date: Mon, 30 Nov 2026 04:50:44 -0500
Message-ID: <20261130095044.1504-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123062519.11531-1-atharvatiwarilinuxdev@gmail.com>
References: <20261123062519.11531-1-atharvatiwarilinuxdev@gmail.com>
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

Hi,

Can I get an update on this, please?

Thanks,
Atharva

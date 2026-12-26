Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254892;
	b=ibK6oQWHlNGSNSD0mbBYj/WW3Vd2f830wUrwPO74eyXAWId0ryu+tZ3PzN8AxToDlcrw
	 4mbN0POGtofOqC6lzgrrvq2ar1tKM4gS+iaJ6LUji/VnAd8qqmhLOkFgTVHlFpPZ5vtII
	 8ozWIN69YxVbhuekuTqS3isWIAJrCwbhRTlyDsy4a15rArKRoAzxFiLOIsO3t3bBD61Vd
	 SQ5LYCLTN4herZOL58CBGA8VhNuaujGahZaV2TCLkEKquZ2MtWX8iKk/HM+/gYbRyHXeR
	 pInCIiD+71oXc9Z58KhzKFKepmLKqVj25WEA2y0zXNM9a2AeRlaqfRprZGmKdXhoAAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
	b=U0cTN1lZt6q77MrzZYaCLgCsO6d8ZHyRCC7226U/xbsJRpLpBvUWkqzAK99vJjMY3zAy
	 QmDsbRHiazRYW1jRbdn7PhA66mSRrZT8wUSsMB2xTPLySxegimmeC7NrOosuOw8RfK9RV
	 rEo2CrM9bkNeopqU+LpHzRtCluM53yLN97nBlCdNBS4sLDkCshuTcUkyVUMNYkQ6QqPMo
	 5CIv/UvNOxfbian2QZF1eLFLMLjzc0+xk9S8lcQIEOXqse9DdrMwSCqggIkFRXvT5KvdA
	 65l7p4+2kSDgGlz4jjaztOhf8KE6UvB/A/Mc71HTUCciFjyS/x6w0wVQ233MAs9ti7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNHlLD6q;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C6C606A329
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C6C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNHlLD6q
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7607efdb3so34538025ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798254891; x=1798859691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
        b=uNHlLD6qMJyNo+u5VCajsybNKZI9BuPypB2ybuq0Cwf7tdlJGWFrIki85P/fu7NSm6
         SodBNM4XP31VHJZSK/MrB+Lxhd7rloJ7iwMwEisQiItXq+AYpQ2DKJuW2+sJN96urMXw
         bBF+5hxcQq3ZZwTQhBmIcIWGgqIITBOZwcuFWriX6OiYREFjBWv6gIVA8XsfTX33l1GZ
         V3jXxp+4zyKiGVTZOOsteuBeNKTJW5Ae6mEhqm6lfsCQmkB/PrYBKT9LnL2lTWa3yzaw
         9iquR8dnSIk+hKsBE/aoNEdTMVPdjMnfNJ2ZMXPka6UWh4bCvrY1dbGy4RFdkNErJKo/
         z5Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254891; x=1798859691;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
        b=bsy1blssRMcnCth7C+vfdG3QRRYVLO3xKvlpcTPVWulkJAwVSz3+bKvItOdxgQMHyC
         UE9abBoCsibyH8KxEESiw7y/YC3XTlE0T0Rr5cvQgZd6/CypsIYMHuDPbAxZLTZ8fYsM
         1W07CXgCrGuWimVZQzyKmJcrLTTF4E68o6Rp00o9CJGP6U/cPhrpJlJx17KgRHnUDDKC
         AgOYfRr7B7w/HhHljKw+zp/xJ9gR5Sx2SteZeJbXnfuCsEOHC1nBBeVVnniLVXQ93Pmf
         yTRMvPXYF7Mb/lLDM2mRwJnu/zUXtPsh3svqDydifS3lw5+lWMw14qn+TQSaomRQNM0H
         QtLA==
X-Forwarded-Encrypted: i=1; AL+hErHh6AULYihOMidYCgfVV9d5gpSZthG7l6lYQPRpWxSFNgGGOlLmbno66qg5yYnSF9FbrotqNnfadsJhZUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf6xwJae94pA9k8oNED0WWD9W3sEX6Wrb0etVCJ14S7l7XuzFf
	ieUu0PkyN81uA9kXxHpw6P61oXzzdVZsxAujOZAzYBksJe1SRhJszLGD
X-Gm-Gg: AZFdTZelrq6WxZaaqaDPriRB5Se0SWaNrKni0sHcqSaiPTLte4xk+69bn2eaHJdeR8H
	1paUbq0GekNMjEljv/X5DFpkaDRiJ/iAl1S0QdohKF5Vp4CMQz+NCIm9FzcjIQrsLAuCX223Ktf
	N0wPgHv3yvFlcHPdCCRZLML+hTvskUBvl3/QIEOlj/lJwzjMiB+klua8ENSZ/b4BpvTtsivDwKe
	7KGVNZP/0WIP+3aX1M+8O2/CI4n/Aw6+AHIEz5ozJYjXARIzMVq4Dk9Zz5vC3oylnkKr00vMDVs
	MRpQnR04uiSZRfZi5v4FVChfcDiZJB7LrAXOygzGzLGXMeGOvTlxY0bjVKyuwUoHubGGyzLKsVo
	rx8FUTU7nV7nFM1Yt9y/2pylgLlyNwMGn3Rxfntd6vUXc3lh3QhphxrOfidMbCmnOSa/V65dF/k
	iCO03GZUBDDXQAvSyBEBBrvospLYBMSK+os65s/agdvovfqXLAxMHfGClt+cDNol0C4Em2QzURl
	3OzcKhI43fhz61vj+HQ+YJ2480uJn4H9AJx/1LLyn7CS48aFZ9qfgnzXLWGHzsz6eMdhEbcNe0m
	xfMHVT7sYCYpH7KmK8j6HpdPiMqAaCA5baNYJzEr1INOe3EEblbv8YxCyBRQSJP9uPFzCTDguJv
	OmxvqS0BRoag4
X-Received: by 2002:a17:903:46c8:b0:2f5:3f6f:128 with SMTP id d9443c01a7336-2f7722fcdcfmr99442755ad.13.1798254891447;
        Fri, 25 Dec 2026 19:14:51 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm62993875ad.71.2026.12.25.19.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:50 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Sat, 26 Dec 2026 08:44:40 +0530
Message-ID: <20261226031440.23761-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <ay6fx9dg6zbMnvzT@hallyn.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com> <ay6fx9dg6zbMnvzT@hallyn.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026 10:54:31 -0600, Serge E. Hallyn wrote:
> > > Can skipping cred_has_capability() when ns == &init_user_ns let a confined
> > > root process bypass an SELinux capability setfcap denial?
[...]
> Yeah see this is weird.  The CAP_OPT_USERNS_CREATE is in the wrong place,
> isn't it?  It is not actually gating the namespace creation.  It's only being used
> to check parent_could_setfcap.  That check should NOT have CAP_OPT_USERNS_CREATE.

The bot is right, so v2 will only skip the check if the parent isn't
init_user_ns. The Fedora login screen still works with that.

But SELinux needs the flag to tell this check from a normal CAP_SETFCAP
one. Would you do it differently?

Danish

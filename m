Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462343;
	b=zsoDs6fd7ExmIFA7gYSi0+5D0xtR6j0yobYwam6sq8uu1xswmqDEThZxEN7YS+WqZhtC
	 D/owVDjstOVfepuLJmxe+iotVGn0iYMBpfOYc6t6KyzfdNeNCtuu/9syq8nOkayBcqWWz
	 6h6N87RSGyKEHaw5gCWp+FndQWpccWW6vO250L/BAbYyUrnsFcDODR0nd/GdSDqzFyzga
	 6txItmbVZt7CzipoJP6cHW2YIPMQ4Vm6qlmj50vfj6Oqs3cMFtXtUWzPRyur9gyjDWgW2
	 LX525LF13EROeExxZ0hxymHXSOgQjEvP0Gg+9ViMtpbw/0Ck1xMvXCGs5sWO4NI/Fvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2IdtD2GJOACptRS+XZeQu/GsC2xYurkfaZ4703WMleU=;
	b=bGmRsltkL3H2QHABEkhjdqeS/AMwjarBZJpAzHKRRIKbi4M0JisKPBjmK8n1EAyfxWr1
	 uV7W+I1V1sjdVrFzUcjCFguXryYHcU0hoBjN2pJP/cfjgbG3fRl5VdVd44hAsQGDaLXFl
	 F3OaIOoGZRqtbYZfMSJE6He1NsE0yX1jLrLkSIJc/wsTij9cMnTwWtG3yFyPhZ2s1Wwf5
	 9DmtljB/oyVTMW855V184yRzlFpIgxKhIBWFeN+5F1tEmfm0OwzlPw9loCQO9WIwWWXmG
	 RoNHVnh0QPY/+Gv374Ot1Qjv1cm+yBHuDLCiFe2iroiwUMKfzw+LxA9aGZfZvK0V6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMEFJ1QN;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0250606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0250606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMEFJ1QN
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d0bb7e38dso825973eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462342; x=1799067142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IdtD2GJOACptRS+XZeQu/GsC2xYurkfaZ4703WMleU=;
        b=YMEFJ1QN2agCCWCYK7m5J0bvtj7aQbd0JJr05zdeKiHF/AF9xTFmItzrrun8O/le8Z
         /ojX07YCEX4msJ3t/iuoS2THAg4Qh636bbx2IEd+mj54j5RTTgMlh0+Efq2NRv5F/M4k
         xyt4bVxfHHTRDEdJGkf6dwAo3ZG7NmcDdRP2QspVtCUfWTm80D2nuZfbrCVKXmIusJTK
         9j6cpYRkq5H1Sysarpulmmk2VpdPL2gt+8NtVjgnYJUz8I9FzEylutxw4SouysEPqrib
         RmTI2ZX2tZHdP62tplPHzvLwEq0HKkHjBUKz1fjrGjzuAJrsVNmg2DTjmB60ZUKMJKZv
         0zAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462342; x=1799067142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2IdtD2GJOACptRS+XZeQu/GsC2xYurkfaZ4703WMleU=;
        b=ThBOqFp9Oc3ad3QA7zSWpGw4O62r0va9xTr9gWQQPR8KodVOUcuc5fCQM2p2SmGRWv
         RMscijs8J+18on5dh/nlptLrA0+rdb7ctUlGNJHxtucgveGbe7TCZPThYw/AH+viRJVo
         X7GQI1VKJtznllRGWyDfYe3x2c+UQfRIgYeIU+pBxIWvnioHK1CCmkVFxTTNsFLhnmHP
         +9d0mTLqyGsQA1d2H8PWLVdMUwiYRz4+X8Ez2SW6U+b21hZh/lUiXaEDV5eK8KvNxfvE
         aUjeunN1HPIRXMiQ3FppGsnQnzWSpFOEW+kv4lBGVg/3MB2CepEBRs9mUysfA9TgI8/9
         Y2Ng==
X-Forwarded-Encrypted: i=1; AL+hErEzBi+6skZ+NFcrCQk5roPCg11D/F0WdNc6FEFj5FEz2QSURgTCEpuEULzWfDg6+bikYFhBStiRs1A3cqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYZJYJ+9bVbszut+6hY5pdbaQ4F2Lc1ZZEYwo+CMeT81uZdI4x
	dAEIOSWSzf1xLUDa4OgyVoym+Zt6d5Nk/TyMPWiDG8EGRQyu84YvSy41
X-Gm-Gg: AZFdTZec7lhQAc2WEBjYlZs5xq5N1qlwE5PHlH411PGw60hdiYsecR+9+HTUfEm8zvz
	j9dpsuP60Y/dERRtP33eyXndKtQP6zKg6w4l5mfENTksFd87JZc2TQvfwV7bPl/XomvY/y+UHkv
	cgjv41hYEa7p4wfMOrjymSZDjLt1DiXKcQghxasKUZBImv+j9G8fbtTcnOCmHPCPyxSKW8s1WYY
	klgeRA541vh5wzvADkIh1R+wSPUFI3G7ldGeRBWsmKviFr0XqprftM0pX4AsFJTVGPGc1iBAts1
	3LsCbLvovhdV1Jq5B03dX0FKcrx94bqfaukTPx9L/PJj6TtsCwfF132loPCsTT/71PBo8/D8WJD
	hPkim1lWXc+kTgC2WlGv6LRbvrI4hSPKCxlMNDwOmYST7hj7IE6nd/RWipb1HiQbkb1zJ0biCEu
	I8D4c7IEAqm7ZyXMtOvcDAKeIOHnpUKIiUW7ytx28pXFZ+bb8rWyFiO2UTxj2o15Efy4aycNmkH
	njzCiQ3pzSTPneIIRNa6EPYISXjMZyp9Kc/LilpmfKoZC2aJv2DkePkshy0s3tmQe9QxaAju7f3
	jKyfayFEem/D37los8fIIMCZpXNeHPu1RIzm9w1jdhiR5dVDlSoJ3Ba3PQ==
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38b181e7639mr29336847eec.4.1798462341772;
        Mon, 28 Dec 2026 04:52:21 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm22321115eec.17.2026.12.28.04.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:52:21 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>,
	Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] auxdisplay: hd44780: reinitialize display on font and line changes
Date: Mon, 28 Dec 2026 18:21:51 +0530
Message-ID: <20261228125157.162199-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHp75VdPgQqKiLmwqDPR+Puoy+E68LD==31n6O+ANzWGs1VThA@mail.gmail.com>
References: 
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

On Mon, 28 Dec 2026 14:05:44 +0200 Andy Shevchenko <andy.shevchenko@gmail.com> wrote:

> Slow down. You sent v1 4 hours ago!!!
>

Hi Andy,
apologies for sending patches too fast ;)
 
> ...
> 
> Since it feels like an AI assisted contribution (otherwise I can't
> explain this rush), I won't even bother to look into that. If you want
> to get this in, take your time to fix all issues you found with help
> of AI before sending a final version that you think is okay for
> review. So, I will wait for v3 sometime like next Monday, don't send a
> new version too soon.
> 

I was trying to fix the issue suggested by sashiko[1]. I found this mode set
issue while i was writing driver for jhd162a lcd, see[2]. So i thought to patch
the changes upstream.

i have some doubts also,
charlcd_open() is guarded by atomic variable `charlcd_available`. but the 
charlcd_write() wasn't guarded by some locking. which can result in corrupted
LCD state. Is it intentional?

also dt-binding `hit,hd44780.yaml` described height of display from 1-4
lines, and hd44780_common_lines() uses takes input of CHARLCD_LINES_1,2.
So can we assume in hd44780_common.c file lcd->height is restricted to
max height 2. this part was confusing to me so that's why i removed patch 3
from v1.

also i think that we should mention in hd44780_common_set_function()
explaining hardware behaviour, such as choosing 2 lines with large font
will result in 2 lines and small font.

Thanks
- ankit

[1] - https://sashiko.dev/#/patchset/20261228074547.81959-1-ankitkhushwaha.linux%40gmail.com
[2] - https://github.com/ankitkhushwaha/linux-temp-display-driver/commit/4793e2b10a4f

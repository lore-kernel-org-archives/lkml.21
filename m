Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781922;
	b=t80GX5SdSLHykqlX6DIXu1OMiC/lBErN0iW2Oyz8ekHd+VC9y7Pbk8mCxGn0pziYxOaU
	 MjyCdlPX6QLY8JXFpSxmkVNnk27f7Pf/k9gvOIoSuxEOG/p5+fhRLngG1OtdO6YdkZd1F
	 8yIjieP/VKMD5MhPXJnfAqZwzZfOIrb+XqpnQz9m5FR4i0vasnkJy6WzzpXyu5UR9W9Oc
	 lSvpOIzvxjZNOJ5+qLQYwYKJztiHvx6qV4Z9a2qq6R1CM1p6AdO/Yp1+eUfw2jyQxLqHA
	 i9RHES0txCAmYH9vzNX7U7dfxs3dlfq4qOJFNlPSBGvcNNvH2WyRwExpVfByeaPmgQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NwrSVqommuncJY4PQCdjfSvwpVhNtqiNw1R5UR9qSGA=;
	b=1X57+EZKAWQ/clFJOLK0NcJVkh+wOXr3rqJb6vAT3GwzQe4E/3B+z2CmBMDLUxLpbaHY
	 x4kiFuvAV8Llk4Vwh3Okj52c4t/RnnIVkllUZqHUJnqlMEkdLqZKzNh9xUIuWKz9m1GZ6
	 BCdQlGFf+A+NaXihwO2v8zyDS/8zKRM+Pam5Py7f1i9EV2tlyfYP59/7m//5DlQ2dU01O
	 kxPUMTUbr7WXRp1DzODJNKYAVHEgQ4JtLLql9LMt0LBejjsn7jC9M9WuzoQM1pCMVXt/c
	 0Epvfu/8t5CKdbkbVZhtIpBJ8vg3O8RdbUWT2vd2ihf9z4zBLm73R4ihOaaAJiGNYFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4zuJ8GR;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312B1606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312B1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4zuJ8GR
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so3032187eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798781921; x=1799386721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwrSVqommuncJY4PQCdjfSvwpVhNtqiNw1R5UR9qSGA=;
        b=J4zuJ8GRGet+1+qcbuoI5mwabL/HKwvbOf5GiUE5AZWUilbQzx6xoaJXYeeiZWIUZQ
         5/cfUdWAOws/GqpODcssR7elSQ2B66+1dgocs+z9/VVyfHI2YxHFHJTNPWZXz4arsg1T
         JIMJuythm0/79kFd7EEIk7+GRhD0jUA5mLTpEPrM5eFno70j4b5Wq9gEujam8cOIgzOo
         SEyl44NfDktTwbxDt4HAwKA1OqFhamKI3O2Vyn2BX7BLhE4MmHoV8SpYLJplAfu3DCQt
         aXIaQsz4+z1s/7X6u9BRAYYsXMcGjFnjc465r5aUPCfj4yd78xI7iyuSkKnkQT0jmAY5
         luHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798781921; x=1799386721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NwrSVqommuncJY4PQCdjfSvwpVhNtqiNw1R5UR9qSGA=;
        b=Y+lKGRvhhV1mVXlDzT5hXPjevEt4cUPsFnC40PKwlCYYq9wbRgFMvaQL+cot2CSbPY
         giVn7gNDAipcnzorAIHUwfZOd1hncKKtvkfuzFv5fhzouW+ToPgARAb9gnecOqehv5JW
         Gs3ZKODZz1kZzs6RKTsAb0fwhrOglRrxRzwwMgZhkp1fhWwdzhp8e6n8GUPxxWOzplUQ
         ZwFVU5edIWC7APYZWLG7soI1/AlOTEjnMeRMmpYzsFwl3a07slID7ymevXR25gsNkD9g
         1+LVw4ZtiP62PbIIInpMKw6dXOUjA9sJ5nsB8B3Po7fKvQ+Kc887JLp0C7dnzKjqJtI/
         Lyjg==
X-Forwarded-Encrypted: i=1; AL+hErHIff1PjaQ9eK+wY0eDoDUCwUELjXqF3HNnfHvVxrBpb9m9lDDZcmmfmtsNFo/tWO/B8t+jHxG9QksXUi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtHVUJ3O6pOYPv4RVu92OhiGZu6XAU+IaqKTCbGL1U4/HHL2ot
	8oeMYbGEOhNP3pJvF8s1VsXTKNW5+og7P9W5TpYJLZ/4AUpMSnbsjWGG
X-Gm-Gg: AZFdTZdRWw9rv7SZZi/bB2feLg7NTvoFq0pMA7YUXR7TTQdRt2WIYNIn/6+QSEYli6P
	8uu+m4lh+ubPDFBb7JcunGZLbQ2xQq4KWJI1GvC20YEZu5AmpCTXoel+Jt49r/yhx5daU4BD2fC
	RJcwTWzS+IHzs5E55gBLKmiiCI0aoIWBhTpQWFmmxPV7uGGMOhC2+kf2rTmiywRhUG+/0O5QYDA
	CEDEfIDkcNdzAgbFc2qdefVuOw/3UA0vM5AAFjDpvQG9gYp6Aux24KCe62Bg5TeSJ48epqFLCBx
	uazc8pFglzB3KtoJ2oJZfjkYuwBdpK0ohVTfnNCAAjkobtjj3l+evCsv2KaBYgLi7X3uMppGmNd
	u4jpL06MlzS/sl4XOK1R9Z+Vr2K1fgQZUyeLtOTp6H3BL7jFzbWbvxCSDvIncK9uWpsk2cYXjS9
	qf0bjQG5+DaoLQspSr8ktLKFkj9YJsKIh0XP9qhvhkwLXZ38Gknj8XDE7iLk18kkCPFXV/rLVc+
	uobPR5a1UdU85zxY+xNkPEiJorYOnpQZ9saV0k/vgXd29X3nuJ3v0NM3SF+7lZsVR+0s2Fx2TGn
	4VUKvAN1KbRJszUjGZ/ZnGgQReoc+usJIzNfyNAIMEgpTP/TIEY3a2wWIQ==
X-Received: by 2002:a05:7022:b186:10b0:1a4:4194:fc04 with SMTP id a92af1059eb24-1c9b96c9116mr29276920c88.28.1798781921033;
        Thu, 31 Dec 2026 21:38:41 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm109161772c88.3.2026.12.31.21.38.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:38:40 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	zhoumin <teczm@foxmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Arjan van de Ven <arjan@linux.intel.com>,
	Ming Lei <ming.lei@canonical.com>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Fri,  1 Jan 2027 11:08:22 +0530
Message-ID: <20270101053824.156781-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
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

Oops!
i forgot to add changelog

changes in v2:
- let dev_cache_fw_image() to fail firmware caching, if system is hosed. (as suggested by greg) 
Link to v1: https://lore.kernel.org/driver-core/20261231084423.35096-1-ankitkhushwaha.linux@gmail.com

On Fri,  1 Jan 2027 10:48:35 +0530 Ankit Khushwaha <ankitkhushwaha.linux@gmail.com> wrote:

> 
> Ankit Khushwaha (2):
>   async: Introduce async_schedule_domain_nocall()
>   firmware_loader: Fix recursive lock in dev_cache_fw_image()
> 
>  drivers/base/firmware_loader/main.c | 12 ++++++++----
>  include/linux/async.h               |  2 ++
>  kernel/async.c                      | 28 ++++++++++++++++++++++++++++
>  3 files changed, 38 insertions(+), 4 deletions(-)
> 

Thanks
- ankit


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123617;
	b=2x81yBEVFBqigW404ASY4X9t5caMnWhGhFumVFhEF/7Sfpb0vqSE+iwDSZLfCqvscxvf
	 pQYIzkSJ8sGFY9toRs4VRcuJrGNjNU9AgDqG71E4j2rHtcyoMaBlScpozTUvFKzGu+479
	 heWgmxflSRahAI3soIzFAGQZt0KFkKtzcMiwIKj11gfUZaeb/wmM4W1bsgdMwlGMRBCyO
	 ++kLdwjEF6DE7EclJ5N3dABaKS12lSndAhdAk2ZA96qaTZJnOxEe30asmCjZDLTb6AQg1
	 ivyN7H+BtSBSCoe/pw/KF+sLnR3uOpA9o10URGOm9Jx86xMarTcFZbBpK6QzOAJt8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
	b=z5S1RHh4xpcIGzcJXuvjPnDUwTm1PpNgy/A7mXzxTLmo+VAvT8JgZSsjk+zKCYyM6HKw
	 97wmpHBZ8bDnBzT0OeQPgO5+PyzDMl3UnZgjszeBrGnZc/tM1x89cgYeUMyrOXJY2WDYl
	 3azX5sHUut6dPeuSkGh2kCpk2NDFBcg9kNa8IwizqvXS5DhmCi2oAXXNUZjtX8yZXkQKk
	 caIJ5hFip8VVLbfjjgphImAe7EjS6BrY0odiGG8SSwQuWyuaWMdslSmHFyaM7C1tukwrb
	 Xs90RdD3K05IADZhrk4mShi2S9cy1v7TcSgYtdQdkTiiyVocQwSbYa6q4DMUxwNLhVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhxyI3rY;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD8F606A68F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD8F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhxyI3rY
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso10372437f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123615; x=1796728415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=ZhxyI3rYfK6NLinxd+DpvfGnAIH6gox5gyyZU7wepBblsYMSfAmo+6N4yHVQBqJ5uJ
         egspR5zGGyO4weOYZ64SWeqqEVjHqH13B6EaWCjLZiB74loungX/74pYrabzMX946aq3
         Vfh+1Q6tcUwdvQS1HrpSrY0sb11RVbqiJLtpSLPb2KxGd4JksaNm01VdaAW3fv4SJwIC
         ZOwr7X4l+mxfM7J1VcgbmczXrUQ2MNYbjdlG4CrYH5C4EqI5IgJs407Lfj35dfty9JIE
         mEcg/YCNPKvyK/NUupJReb4SE6DHixLCNpUVQcVBjvTOBV4Za7OdadfnfJUM/k8/8Jiy
         LXrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123615; x=1796728415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=uCutYXVZU6tyMAoi+gJ+wYJ6ZJao/i0/0jblsdLqNSE4UOPb0JcVDqS7oTmLFQ+JDW
         92t6MJ6rlQLxLEJzZFFUpVKpdICTbC0JenAruUHzysvBvWPfy4F34yi/zw+EXy+tJsKg
         KrHPx/LUHincuxXa+yFkDX7z1vv8RcOYp2sPqvv1CndNbLurwl4bfOk7kETFPmjYIAcQ
         wUZ9u5pru6wrDwgDB41icaDBFGmd+GWRfwaIa7dFx3o5QQPWs3Os5+2oGeRoU546LIhM
         Ih494SbJQXF+vyIxmVkQjb4wP3YDSW5Lp5vmyaHvWn+Qlfki/B063nRxUnwZxEbsiaqf
         dIcg==
X-Gm-Message-State: APuU4Z9AgxJVVM6/XwDF1SINKU8HnDoFepCkzBCMcLCeleErtbx5F1Qh
	f1397tTz9AWnrma1Qe+G1u3GEGq2+S1+KDEnPnrSpqOfKO6zxzwCdu9G
X-Gm-Gg: AZFdTZfy9zVoxNCUBRXnr4HGXddbs8/p7ZzuitpFIVnvN0gskTonXNzRIujC8DuGAFi
	tZW/ZIvSWMRYexGB21WsuEnx6XIAkSe+6mt3F2cpgBPkJe7IndzhbBTwN3EVW+b2PRUcyBDcHGE
	pGtcJFwAz/jktQCRbeXvcqjanO2g8g8nwODG3ow1u8J1NQbPF6kcGebDXtiDVvMf7Tuhr0iAocp
	Jx7aNziRELcHlNHWTurvAfw4R0EeGdl7wC/ZhUXlyFHAG1zIaQSGHfHbN4wZOpswvyrmfUoITVj
	pwXyhZj4eFJ+UAOcAydQn92eQfGOFVuwYTpfQ1NhkuB5ABH6UrVgzrm2VisGQhCo0exhgA8XFLd
	4xjsJRYcl/xfOjciVmxt7a+dDx7i3v63cE0QMdTCARYPhg6w4lSUJI5bZEN+LkHWQoxozE9sBuW
	38UwoRa1lMxbzuAjlu2lWHYqq9/QL1lzvWd/Lp/5XkHyysxTpAd4tdCdEU+6xpDz6mXuhbAroTa
	NOLBwYN1o4Z1sJaC9DvB8XStSbp2qq1R/YXZaHQbcQpZErp7kajKa0okRt2Ozq+sHIaAyqjD/Yu
	r8XqxTL5MbsxlD9CkoPoYKrxL+khcgPuUtIP+fd/eQfoZef8w06iwEOCMQbqV9F9
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr666940575e9.11.1796123615226;
        Tue, 01 Dec 2026 03:13:35 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1584104195e9.14.2026.12.01.03.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:13:34 -0800 (PST)
Date: Tue, 1 Dec 2026 11:13:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201111333.2bc36726@pumpkin>
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 20:21:39 -0800
Song Liu <song@kernel.org> wrote:

> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> functions"), every function marked inline is also notrace. When the
> compiler does not inline such a function, the out-of-line copy cannot
> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> be livepatched. 

That seems entirely reasonable to me.
Anything marked inline is really expected to be inlined (even if the
compiler decides otherwise).

David

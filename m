Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840004;
	b=ciVxIzK8bCGIq7O3ZYzU7K9giJ9Cac2BKexrZiBujLD+WTF501IZCjc5M9YpoeRdmX0+
	 8oKlM4NFSQU46/bZPLYtkpIxWJ6+7rlQMGNtTJ8hK/PXtlt0biF8aEL39AvbWpslLR+q4
	 zYHdBoDZnhVvexf5ziupDf7vteLApt14nA1doWAhEY2OE16b/iqef/Jg8rxdjCCRWAHZn
	 uLLm3MWA4hkfopBuxVDcYpfJP0nB4/CxFmQy/Gd5vJC0Ech2KSgUTPHnSGjNrJ0Vbxa0M
	 IlImxhLqNvzRXAljeuxgPfiLon39kXo9N2SDJ1Jxab0yqEyjJJ6GxZCUor9d41LflKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=/tGETDF2QU7rQV7SPkOmuh9hympKKaMSqJNU/0UD8Lo=;
	b=Swybodi7zQS/vmG2qedVVrrC0b+HMnbbDtHpNj5AxZ92aOo8upexTBbluymJwsR+kofB
	 ZUm4D9HZX6aZZ7oudnlzYNztqMLEssEGaiS5f2ag8QMELMbmSHXb9fBJLKTcguUuz9iuB
	 DccaIYYqTgBUL611bMvgzV7X/NWTfpC7VHnVYoH9BCzADwHaxas1QnULgJXvDsweGC6ZN
	 uOGsDu2MTwpnFNmibQYGbXO//CFbru4mAM+eWMX221u+6DE2E+acscAiZQAJUyisIROmB
	 ob8axbU6IxnW/C0RiI2ntDRzyJH88zev0zsGvBtxUNF2k9ag3qm8JBFe/8zuWWk/Mog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="vfCzI6/d";
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B655D606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B655D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vfCzI6/d
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4f4095a7aso12892737b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840003; x=1797444803; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/tGETDF2QU7rQV7SPkOmuh9hympKKaMSqJNU/0UD8Lo=;
        b=vfCzI6/dS1foXXSuirL+bRjFZhJi/CWbeBOR8wjqCuv4pt8SLRd8sdyWaq68fIL5cP
         dk5C0iDs0d1R1CO+wpR7ffhDQQIHtLWITS82DTm3JRu23UWKfn2EHpyekuah0cEIe3mu
         55vtA7qDxUZpSGRx7Ig2G2/zNrnKvdE88plqw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840003; x=1797444803;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/tGETDF2QU7rQV7SPkOmuh9hympKKaMSqJNU/0UD8Lo=;
        b=C2mHSvHweg+IDYyQng3S88vccOQmo5DB4Oy9J0A5uDtsMGAdob9znT7a9u3+ZCxz/7
         b95eyB8PBnIqDVK9dH4Goimc0Nrpc53k5MgQpYUMooJCgFDWxH5412fRAowqRDQCDa0T
         RqI/9sUNIynDhXa+DVjMsAvwF3STFQVDOZNXxJkm69FRUD7VnCgZ1fLEAQpTt9ATRvXY
         xU/o0CvnpqEQ88o70UgHP13xulgYOzspeDGEHhaxmwBkW51VE5p+NXc1zTKUDhXnpEp3
         iPHHTIYv/Trs5eEuuHsrUuSM9LauGd07SQ6ciGfW/j0U0Stf5fMYVRykmbnvnirqX7B5
         6vLw==
X-Forwarded-Encrypted: i=1; AL+hErGw5HNkWcG6jTQCD5F17WlmbUQWqirPR4ohLTWFSYvr+XsUOZVKTg4qqC5bcX/+emCaKu1YHXNH4C1TzHc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SaQeCCH/mX4F9osmkQmzUnhIOp/fBLeUhVYKJSUDkx0UOES0Y
	a+xQLwWBm9GIYm4SGcG5+n9f8e0D6Zhim3VKMayRxlQYPvVayu7yC/Vr+HITmKe/8Sw=
X-Gm-Gg: AZFdTZe3WpHEoF5YvvrF5HOMZuMhnuhIFnTUtGKi3PyuwJxio1xy1HGZRnI/YIRxYxl
	j4fp3kVIf4jVkVkSXkKL8d4aUlikq4ArXm1td5VpYuaAZUePW5h+ef8BmmSmZh2qyOE725f/8rM
	+vIQCu5lY/AW2Y/MATFtW4IWxmv3ZK3eetZOiLe9EoCUf/Y0QnsMwoWZwIDJe8x+/b78ggSssg/
	Yj4JM49ZzMu9o25rLUWn5lUfRgjFai10FFUQjVwUWLpnZ05rufEzMEJrQSqYB1AleRWgmXtr9yl
	LGAY4b94dCbXC3yQodpdFAjEC+p+62pDKulRdliik13XH2KB4JCyVI5aS02P8KBjkasiiX1gcYR
	Pn/zpZwcLWs33nv6kBsv7ZOVmldWNatJalgdSyYyJ+nWaNLU3J4TT8MziIywqpR3VfaDEPJ2d4k
	hO6YjlWG46O6eaBXESxGze/Jsy0uIqfzxq7K1F9AbXgBH3cfPC21GBTR/oo5c/yMC9vkZS3+AAU
	Cxxy1VkdiORi0evki+vuOYtIVXuWLizzww0B+u0lJpidvtbo3ekU9AKczhCw03NsK87TY5yWQAw
	bdCKk04Vo6kHNeZO2mU4RlFdnK6ydqOMtKf5rHB8Wt61Jb2VWVVOwJW4T9yt9iWZrHBFz5sIgr4
	6fyS9rdFkz5Rj1Mb2rlfF9S25GpbEE2X4hyecYE+gL740u0PwESJEmGN7e7FLGJlcaFAF2OTf83
	JIRRfNxLnHQUKTgIcBAiCLPWvK9sTa9Sf9uwZUdUF7WvjvKcaqy9SrGNppE/dYNWJMDAI6KlD1J
	AKPDx8ezQ4PMsZLHrI=
X-Received: by 2002:a05:690c:a412:10b0:8b5:f570:28a with SMTP id 00721157ae682-8b735a8b025mr14789867b3.39.1796840002774;
        Wed, 09 Dec 2026 10:13:22 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736668ce6sm13172957b3.12.2026.12.09.10.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:21 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:20 -0500
Message-ID: <cover.1796838321.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/2] docs: coding-assistants: Tell assistants to search the
 lists for an earlier fix
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

coding-assistants.rst currently does not tell an assistant to check whether
a fix has already been posted, and thus an assistant that follows it can
end up writing a fix that is already on the list. That happened recently
with a sched_ext fix, which was applied and then had to be promptly backed
out [0].

Patch 1 changes the procedure's steps to "#." so that Sphinx numbers them.
Without it, adding a step means renumbering every step after it, which
buries the actual change in the diff. The rendered page doesn't change.

Patch 2 is the real patch to tell the assistant to check for prior art.

v3:
- Only stop when a fix is already pending or merged. If only a report
  turns up, read its thread and carry on unless someone there is already
  working on a fix. Link any earlier report or fix in the final response
  (Andrea).
- Add Konstantin's Reviewed-by to patch 2.

v2: https://lore.kernel.org/r/cover.1796791543.git.chris@chrisdown.name
- Use curl against lore.kernel.org instead of lei, which is unlikely to be
  installed, and document the useful search prefixes (Konstantin).
- Use b4 mbox --minimize to keep the thread small in the model's context,
  with a curl fallback if b4 is missing (Konstantin).
- Fix a typo in the patch 1 commit message.
- Carry Lorenzo's Reviewed-by on both patches.

v1: https://lore.kernel.org/r/cover.1796704776.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home

Chris Down (2):
  docs: coding-assistants: Let Sphinx number the bug procedure's steps
  docs: coding-assistants: Tell assistants to search the lists for an
    earlier fix

 Documentation/process/coding-assistants.rst | 53 +++++++++++++++++----
 1 file changed, 44 insertions(+), 9 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1


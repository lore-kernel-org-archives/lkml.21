Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797593;
	b=Tjn5fQY+d468ENGGvuRsO8Lg7WtVSmAwrTzgxgEppEVEyvpF9sth1YvSUiwjH7j7xaqG
	 KvvR09beqNaWBaKif2vQSPoxnHFdq7bMBknBLRN6mxzJR1gciuLZ4uyGoSGIWBqn2zA1O
	 cGdC9TIvEOtwtTP4o1/mOB1nPYvF4uCPngxre18owWIriaUOwfWc2vY2TLh3wbJmPUpyP
	 e02iwFooE2loYMgKdsieBRCs2fWy1OtVgAoKAnkjbVTbMnOwB9GhD1Wgn2BwE9cnH7Li8
	 u7gJMhWkByucYNovJa9p/nyXSgNgG+vsVnwWiM3XuSRdVdiazoUb/0RjVVuE8pAquLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=xzABmjczCwqMCCEdpfEXDPEc/PLC/ofP7pH6b5yu+Ms=;
	b=I2lZHvTulD2TwjGKratIkVtvc3eqqKfSszt/bRMHOxLU5OPuBrlfMw2oY8Vg2hyq2e28
	 6faONocGx2OBe162CACNXsFVLMY1Qq9xZide0+zv0LMta3Uvk8s9jQkrwKC07hP3eHfZB
	 tPCzipCk5vN3TUpPQSRfu3xWEUvxOkNlU1uDrpW7k5b4s2r+A5KZiLEBmxOOgOi/QBO+u
	 ra9S2ljjq1I2yqhCLleQpE9eE7K5b582NJm6+RGvRBUe7xsNx6Vxle4y/8uYkA2mX9LvU
	 3HkofrXv19I+rUt70edLmmMWxdYv+atruQn/Dg5kmpRW90c7BR4/pJ1a9EiQlW2ujmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wG3Nximg;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21970606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21970606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wG3Nximg
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b6fc6923f7so8263327b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797592; x=1797402392; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xzABmjczCwqMCCEdpfEXDPEc/PLC/ofP7pH6b5yu+Ms=;
        b=wG3Nximgo3BKj9B3kdZTX5WeyXnHpTtF6LMvObaZ+i4yw+AEn9LYcKByk3lqhWdA8j
         zaAcrGG3OZs0W7zbOWNFHIVAm/CK3bWXcdIO2SKkItrNyOqdRVdhghjOGjBDoVKontzt
         RlaD1tIysNUPLr5BKu4sJn35Mn5o6CK6aMAIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797592; x=1797402392;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xzABmjczCwqMCCEdpfEXDPEc/PLC/ofP7pH6b5yu+Ms=;
        b=DK8pPyl6PqKoWuBLZ2ORomRgdIrtSAGqLNTIDYI8iysIHLRRM1TY+UOwcnsubx2kfO
         T0m+HiDGOyQmrWP44rheIt4SZIt4xSNaK5Ltjf5Y0B8vFSX286Dg6Ou7rWJ4qGvLoo7x
         cHyEKGo1st7rYE9oekblUIm6la6Fn5SAQQyOBTUtzZ6LeEAOq/fdShjtXGFNuwbYJw+w
         LRzOGqwGFNxehYnVINaVlvcNF+Fql9NmddD4feQoGt1nAuz8oNGclEyyWpWdufy5zzrZ
         8P6kqVSW7BtVOK46qKlF7ectH3WPVuBFKS0AK5bn9mtXqlGyKbG6t5zSQRSnF3QHvYs+
         p5wA==
X-Forwarded-Encrypted: i=1; AL+hErEMQ+tGxM2Y4w/MyzlIRk6Cz7AC/Gynp1GzL8JVoa/dCIO6iuXhTkuO0UmjnsfyKi5sGqzHz85QZNArIVk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WM88EHNVys3KeX8CiTN1m8//UYX0H51VmuWSnSlPAM5b8uxVl
	zvfaLI0WvQ5jF2nsVZ+aszel0ztL86ufQDiJrBOApDbOBg5uPiYDwJxTwiDV6CWkp55x1TnzUU0
	MlLxiVyQXXSL+
X-Gm-Gg: AZFdTZdCLQMo751FZXl8u+BH0BuNgJmWEo3+nsyLtdTHp3PWXwocrB0MXi1dOXcjtuK
	uNuL/aELXoxtJ8GRxjpC2GFpDCYw0kae6EjPV59lpcS79sthi8HjUkpDySmbHjTajAUoC9lUqB0
	bUcFz6czTuAhULuB9lFT10MZ18SCe8+yMlcZ1nF1eOAem04TSteqhiKauInXbu6citLfEgyMV3I
	BT/GOa9k/TspQlsnMljS0Zeef8mqgT6lxEPjZRPPt+96wRknDNc2v1eAaP5pdsOalenPN4n/1hY
	wAAp4YsCBLWqlG+Xg0efL9JhYeBlApmyDKM6VIGpdHDVCKbp8vh7wgDt7WY2WjieMnDneq7neWK
	57wrMAePNWpY0iXhi+S29T0klcV4vJ2gjLPocvR0UkTYSSFPV/r+NMYAuVn/EMd3bykg8WuuGnW
	GLROT+NsJX4NRkhCx7+RwQ/c/pUvD6a+Ut1qUZVPt8WcS+lnQfyv0UNZcPYYkLLOwMG3dKPO1yi
	3oZ8d6FB6ALrrV0rVPJPmZjUP+6AXI72CgtVgNFWbNIFiB9xkn3WwzhyDIt1apCvf++T8ii5RVM
	F+VhbWjF8FAVWfRGFuQCdJ4h9kFZhR+KhxfWgqAWXivZdiGd9ZbjmlMBAhnxuMqtO2Jy47tZsq7
	A1PJwWyjcMntUg+zCjWd1DYnaG8I+K5LdhEALZ9NUfcLsuMYADzmgcpWo3TTDiw64QpiS0NaUb4
	liaFH1K0DTlMxtOUCGb3jwBG/e8mUo9C++XV2cnOmQdwDCeYPMQKGjRgI2LuHpiAgiqKi5gc4Ef
	pkZRptCBQJCSh0up60=
X-Received: by 2002:a05:690c:4444:b0:8b5:94b8:a17 with SMTP id 00721157ae682-8b735af338emr7200977b3.37.1796797592111;
        Tue, 08 Dec 2026 22:26:32 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73670192asm5986427b3.42.2026.12.08.22.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:31 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:28 -0500
Message-ID: <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
In-Reply-To: <cover.1796791543.git.chris@chrisdown.name>
References: <cover.1796791543.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] docs: coding-assistants: Tell assistants to search the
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

This would have helped recently with a sched_ext fix [0]. In that case,
the LLM checked that v7.4-rc5 still had the bug, wrote a reproducer and
fix, and the patch was applied shortly minutes after it was posted.
Unfortunately it then was backed out shortly afterwards because a fix
for the same bug had been on the list since May and was acked in June
[1].

Obviously this isn't really deterministic, but in my tests with a few
existing pending patches that aren't in the tree, this does seem to
cause Claude Code to notice that it is doing work that's already on the
list.

Link: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home [0]
Link: https://lore.kernel.org/r/20260624091648.271891-1-quzicheng@huawei.com [1]
Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 Documentation/process/coding-assistants.rst | 30 +++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 562ebf3114da..53d669f6581a 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -54,6 +54,36 @@ these steps:
    attempting to create a reproducer to demonstrate it. Lacking it may cause
    the report to be ignored, as many unverified bug reports sent to maintainers
    happen to be invalid. Stop here if it finally looks wrong.
+#. Before writing a fix, search the mailing list archives for an earlier
+   report or fix of the same bug. This is important, because patches that were
+   posted but not merged do not show in the git tree. You can use::
+
+     curl -sG -A 'coding-assistant/1.0' https://lore.kernel.org/all/ \
+          --data-urlencode 'q=QUERY'
+
+   which returns a short list of matching messages. Keep the ``-A`` option:
+   lore.kernel.org may refuse search requests that use curl's default
+   User-Agent. Combine these search terms:
+
+   - ``dfn:path/to/file.c``: patches that touch a file
+   - ``dfhh:function_name``: patches that change a function
+   - ``abcdef123456*``: the start of the ID of the commit that introduced the
+     bug, as used in Fixes: tags (keep the ``*``, because tags may use more
+     than 12 characters)
+   - ``d:YYYYMMDD..``: skip messages older than this date
+
+   To read a thread from the results, use
+   ``b4 mbox --minimize -o- MESSAGE-ID``. If b4 is not available, fetch the
+   whole thread as an mbox directly::
+
+     curl -s -A 'coding-assistant/1.0' \
+          https://lore.kernel.org/all/MESSAGE-ID/t.mbox.gz | zcat
+
+   or a single message from ``https://lore.kernel.org/all/MESSAGE-ID/raw``.
+   MESSAGE-ID is written without the angle brackets.
+
+   If an earlier report or fix exists, stop here and tell the user about it.
+   If the archives could not be searched, say so explicitly.
 #. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840007;
	b=Dr0npY5L/xsuY15ikpJP79kzi2XnbvWXigkvnA/hthNkylMdHwJbhmkWyRmuRp1dWjvV
	 +ajrY9Q+eUTVK97szTmmVr8KXo9S0s182/zWcDYX/1TbNgqLxX7D+/FVRX2vYNWXYMwVj
	 XTj8L40MmaV9lvJSjswcEHtJj13dfulpi5c9txlzHPlB5RRt4C8jcOc9+o0AfNMVrj5UO
	 lDULOB9E0BqSZfgau4UjaMvUAqUw6AUNcEAY/n6/1IR1B+U1vtqPY4wuo1PLE27ZL+cxH
	 B0wPhR4zg2l+RraqmzP66RryGxDgx7SW0uOvhtc2dGgdrBQ0wm/qNOJ4plRwm5QYt2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=U6XUo9iynAUYmZxKOEK54r6EXS7BJWxT8enqNn10KF4=;
	b=AQ+YC9Iqr+wl+jbHfDJC6FBU0ufFWjRf476FqVd81lehk1taOaXa8WY+wHegL7GFyX5E
	 aZNriAamL0zy7omqNXnPhHXgsTx54IJa6nKT9rvPDDFB7P/VPtS2h0UDtBnSpD2/EtK72
	 zcQ6AZBbhOB8WpoQtuqmHcaa8XM7Sykibs50DlZIFeQMljLO/Z7f9A9E/JTywyNmqYfJm
	 3e+djj2RfchcbeJWRPNKIZTeiQzQI61LIDjtvG/uYarzvfgKgopk4soTDmduUUCf3PekF
	 D9Avau2+8fYdfFhZw/25Nc5UeGnKXoUKK5TLjG3GAKJUJSJNQ4ksIg06Nkr2jZKw9wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bTm8R6S3;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F9D606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F9D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bTm8R6S3
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db763cec7so1215373d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840006; x=1797444806; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U6XUo9iynAUYmZxKOEK54r6EXS7BJWxT8enqNn10KF4=;
        b=bTm8R6S36H14rBUcSPDLRGJldUjHuQjLf92frOxlENSrc647H/fuYtYzIklOnm4kmp
         DkS5oeXeZQmhLLgeRdQWYL8gd5U6qDysW/aHxvJQNJtPGZx94KhQE0VHsmIOTQEI2zmM
         5pvHZ04erTn6DEu9MZl9wJgNmxrn/ghokUKrw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840006; x=1797444806;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U6XUo9iynAUYmZxKOEK54r6EXS7BJWxT8enqNn10KF4=;
        b=iiy9QKLqtr/X5aYdKgUYeTGk8db0XqcU7S0kT9EBPhY0Zux2Xsai0IO+kc+gLqB3Lw
         KIi3b5NFvt8AZxVBTcKIUDgypH51Jv/hBgm7hjrGIBaFeae+cFyQnXFQXVDZteRSl+p4
         tXY0EsmvRSDyu8TdYs1lLmOJy9NkA7TU68a78FpHiwC546ws6wBC9TUrPYR86LsmxpRM
         ZHbMuA4bjYmXnDeYwj53perFLe2PFBnxLiOl19YDeB2w1eZjayxm8LT3temsTr1T6YEv
         Zj2t22pNT2Xz17Wu1rDDIHunmxg+D41dGTB4qFaKr4JoN2XlsMMS53iHOKlRMV3aULPf
         7Wfw==
X-Forwarded-Encrypted: i=1; AL+hErH5rpLNJOSedUEvWyHrXgNyYCLT3lFbn7pvVmufch3EwkkfJ+i5rsgQYXEZdvfiJTvxWLoDBhwcE8LJse0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3Y1bg0MwWbvOH2WyGmKV16A0bnghJmSuF9+MFtOzSYpnj56Z8
	6lipd5oDwAuzXQ9NdIMoSGqIZklnv2wCRUSFQWCSbqBjJuiRtsIlx+XiIcBeoVxCuEs=
X-Gm-Gg: AZFdTZeRJKBVOBeukfAAB3/LL/ZNya0uAoOPsFQDfXFNdS0KxRu3P0bVZjn1nMiAiOl
	Stssp889ntub5IvZcCGfZ0QyykaJNuqIfFYLMyJ+UpLoaXJw3RNF9mo88xCRcFI1OuWQ3sF3Msl
	6pGMn8KbJFgYYWP7EBFJBDuGymojls9mxjIlxFK3UFp5SuQupPKkRCSljTMtpz8qy3s393wjKF3
	/py/f18IWTNr4jfWxWHK/sms7LbC37WGY+FkhrGFXF+kmoUWx2rzT8HCJm2+HJYN5wRmmbwBXmV
	WYJMi1Q0RdYm4G0m7nXaB56N9HPtTZ857MpBPVA4oBw4HB9P5l8ShcKGRFkyYg3uM2OUoCUB4Hd
	roWxPHMsHBMHGym3yRD20Il/vtwt9Pr1X+Wwgv2Gr+kOU96BgyGHOLdtVmHLPtML7ZBlgYX49x6
	W0lJk2zYgeTF4kX3Fu2bMm7+hlJDCY3Sxx7AjwLIdx6W2lgTw7jJICA/ZpjOPf23/UNzUkqUjZh
	f1pql6F9kSMSrxY6Pe2NTziQ/cDtnXk+u10GMl/x4mX3lN94dGE8aObSX/XDGWomgDDKt3k7b6C
	GoSEnuRd0SMMUaFt4++EyqSU5Ccr3XgZQlKpG9LyoO6k3HZ6MlG6bk39ElQ9ZuuYc13sPyh33sC
	252Adf5qVFOG/BMaK07viVyPtVzuiG4apA7zK9doSCvDqBBLQueQsDVpiCaJkTJcyNeWgrOtGyL
	acANj4J69+YiJ6Uow0IUZTCwye+XI4U0dnHemewxraewgyN5e094vpiV79zHb6DMaNhbSBpuY/v
	wZtp2wMJvKecPTBys0=
X-Received: by 2002:a05:690e:1509:b0:67d:b08b:efa0 with SMTP id 956f58d0204a3-6802db16fc9mr1064826d50.133.1796840005956;
        Wed, 09 Dec 2026 10:13:25 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6da0sm1677767d50.7.2026.12.09.10.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:25 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:23 -0500
Message-ID: <bdaf63c4b6e0df3f95fab4ec406813a4b9396a00.1796838321.git.chris@chrisdown.name>
In-Reply-To: <cover.1796838321.git.chris@chrisdown.name>
References: <cover.1796838321.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/2] docs: coding-assistants: Tell assistants to search the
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
Reviewed-by: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
---
 Documentation/process/coding-assistants.rst | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 562ebf3114da..cabdd16f6345 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -54,6 +54,41 @@ these steps:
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
+   If a fix for the bug is already pending on the list or merged in a
+   maintainer's tree, stop here and tell the user about it instead of writing
+   another one. If only a report exists, read its thread first. Stop and tell
+   the user if someone there is already working on a fix, and otherwise carry
+   on with the steps below. Link to any earlier report or fix in the final
+   response, so that the user does not miss it. If the archives could not be
+   searched, say so explicitly.
 #. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
-- 
2.56.1


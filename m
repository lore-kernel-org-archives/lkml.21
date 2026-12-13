Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157141;
	b=RCTDmJkz4PJfZ6VBL1EGxVtEKx2mBw0CAKrNlgjbhI+TocCXCfriFN4VTrcTLq1xJSeK
	 zKXsCzQR9VXbCLTWIdWRSoyC2jGKcZ2TdWxqOVBXzwWj9pRl8EeDY008ZUCAvmEBEoGgo
	 kJ24nasB3BBZD+tsoWdwp5+b4uR8nSWcJ/fq+4VVjvVa6vg85dhR9Ig4tW3mFUHcOvY8D
	 Nh6SJ0bSoUNwOCyaLFMVGg2PXhNZnBNhZDAUUWQoI66wBmnHvxUjTOsT/inVwlI74D1l1
	 5eHyFk/Pg4uiUlq5NUjMSj9X9YEG/fbmgEqnKteuW2SNysbzuWILugvOToNm9cM8X6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=IVy7JkuUem7qdGn/tLwe6UXl10PoiL41bAiAQFuVsUM=;
	b=0t+61QXF84M8Q+0oqaAjLTl/MHpXy3zUXiBPk4SDc9iDLlGPEzOc3RgwR9n/YV+e4oMA
	 RcL9r1e7fjGkxbYZ+EX2EI1qpjW7+GMr6CvmKS1RYBWoPmdx49GgjhxBJq+9zfECmkHRI
	 qYx45r2moJHN4/Y8b5JyYH8PhUyaIQA4nigBqQf7EFtFUjOj4DjszfiaNGyf7JpYa7W6j
	 iaKzXx+Q0Go9wHcdV2kLs+BVceWvXGC9QWGpwtsoRJJZrJDVgG9SCdQ1OnsIwBVtlC/am
	 w+DCCYBtK/2mARM+YzuQQJnrrmWQwjZhOZ6WRGkbU/IPHNfMvWOctkg8xZEj00qzSyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwrlQaiA;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD21606A684
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD21606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwrlQaiA
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso78605e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157139; x=1797761939; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IVy7JkuUem7qdGn/tLwe6UXl10PoiL41bAiAQFuVsUM=;
        b=hwrlQaiAp5VtvJ6zk+92YpnYt9fpLryUVclJAzP5+Rq56T0m3aV9SaBjHP8ek8loxK
         lx7jc7vRAju7eGdV0zPIsHHoAPRpW7js4BLcq6Q7xYZOtwJC5K8fnYvcYnVNPDZG/kbg
         ysyahSzYjY+eJYpY947CUENAsbIPjwN8qN4Y84EUIG3/GEeAVutiTllg4n9mmLeCIyh0
         HF2ckJI6z0g8oWJey3lvujuVupEPMnEddelQ3ky5QHcEp6f4YiAMe9UyBHjdBT948+eg
         0zteW7lPSYYR6RaVwBiofwN+RADQwYpfmoMhmnla6d7t9mQW0P+KCi7sygRIUKweR6sR
         UzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157139; x=1797761939;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVy7JkuUem7qdGn/tLwe6UXl10PoiL41bAiAQFuVsUM=;
        b=tE0w79ampA21ea7vN580gPmDJ7CgSytkxbdNHuWoKFOnZNUz7Q6TPla8doyLU8XSwk
         OA86HOwNe9F84QLZ0QMxQ35cXd/5oGr3v6qwKzzTkNhtervsxgVZkGp4sq4LAGyRGQU0
         0ZftiJpiQAigpiAfF3SMhEGdYuf74UYuEAAR8JlIFwH85nYszza9QMqmVCQPLMTyMMfo
         AMuSSj4dY8igGVpBUdLXdjZKANKQHFZNhpj1ZYkMDujCXrrqOuyz2ivWlyd+fwOaN1WL
         TYM8hoABM8B2lqNEhb1xOXSWmrJooi9bpIdvTbtRiNDw11xX+0dpNlU2BbHge9dovX5w
         LXug==
X-Forwarded-Encrypted: i=1; AL+hErE5OSNLvlePA7lFA0tlD4CWJORe1XmLBb/SrDWgHS+HBPOMKXptQccmyDiV6uPyRWT6gH+SR3GJdy0W8F8=@vger.kernel.org
X-Gm-Message-State: APuU4Z81xF3wqIUPYkxnhcko0PdT3Gjy8MsJW7LXEdgdEbGKJ0Yjyikl
	g+qWmUUAqFxUBA4ir3lutVu90ZcKXNDf60++yIxbcq+WVeTHqfw/t2wF
X-Gm-Gg: AZFdTZcfv5X97Hl92dbmLZp1r6z8KSCjgSnzOxBU9AQUM3eOn/+DpzwrYiMEg55XB02
	TxYYoBAaEdMFD47Ir2Y4WD/Ph0wE85CXHjWxay+HdHcppUdKoTwAIhCdcP6ddnQF/zDLmnFHbWF
	bcZyD2E+zAbot+eOMB7I3Ee1ZZuDjSWff7HJUAIAHLDgpxbYfkrF72tW2LE+erih+s4ZiJimmdy
	8mOYPBCghrotwqTcsq3udofKKeKaQbEml+AKNUMoB0wZWKPIZX289wvzSzo+5gyGal4EeRfNd2y
	qgvRr37+RI4u3vEvC0LBfxYH+IVOJummGU+hew2hv9FKrlv+zVThWtQp4zlnHfro68UZLPi2TJK
	aC8wlgoAMx7wxK7BHhd/qBTVAuFW9PxbmHO6g74klzdI5CGwjzrW9uDfaLbQszFiUcC3WdQZKhN
	WWno34xfAGZUQVbwBoTgtNYQjB2h2DEQbN46v9C7+QhLqOMMXhXQDlbS62myXPGDthKqcAu+BsG
	QVGRW+wrT5forpwexW3Vx1at/H0xkcoqxHFi55tuVVo2O4pF4zxYsiQwZBlqxR6xWNjaAg2LjGH
	8B+xRI24dIl32n1lLmhJd9UQ0FmT2tE+yH7Y2aFu59smD/QHPVbidETtdTivEdcwuJP+aRsCqNy
	8n2M=
X-Received: by 2002:a05:600d:8641:20b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bc3a46fa13mr21844455e9.1.1797157139437;
        Sun, 13 Dec 2026 02:18:59 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm172577305e9.12.2026.12.13.02.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:18:58 -0800 (PST)
Date: Sun, 13 Dec 2026 13:18:55 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 00/20 v4] Improving latency of short slice tasks
Message-ID: <ax5vASLVp2oLRar7@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>


Hi Vincent,

On Fri, Dec 11, 2026 at 03:10:58PM +0100, Vincent Guittot wrote:
> This is another round of scheduling latency improvements which fix
> some remaining corner cases and start to fix somes cases when multi
> short slice tasks are running simultaneously on the system.
> 
> This patchset gathers 5 different parts:
> - Patch 1-2 are small cleanups
> - Patch 3-5 implement reset of positive lag
> - Patch 6-7 take into account slice when selecting CPU
> - Patch 8-12 add push callback for fair
> - Patch 13 pushes misplaced short slice tasks
> - Patch 14-15 add active push of running task
> - Patch 16 pushes misfit task alone on a CPU
> - Patch 18-19 rework feec to take into more inputs when selecting CPU
> - Patch 20 adds short slice support to EAS
> 
> More details changes are available on the Change section below
> 

[snip...]

> Changes since v3:
> - Use the current cfs linked list instead of a dedicated plist for
>   checking the tasks to be pushed.
>   I haven't ordered this list as also suggested by Peter because the
>   periodic load balance moves tasks in the list to try to not always check
>   the same tasks. This might be considered later on if needs arose.
>   I also use a max loop number to not overload sched_switch.
> - Removed the decay which was applied only on local wakeup as it was
>   creating an unfainess compared to task migrating at wakeup.
>   It might be considered later when both can be decayed.
> - Cleared not only positive but also negative lag at wakeup as a task w/ a
>   negative lag at wakeup when it prev cpu has been idle means that it has
>   been dequeued before the end of its delayed dequeue and its lag would
>   have been cleared otherwise.
> - Fixed some cases for taking into account slice in select_idle_sibling
> - Fixed support with SCHED_PROXY_EXEC

Well the crash that I reported on hackbench is gone. I ran the same commands
as on v3. I just wanted to check that first before running more tests.
The series also applied smoothly so it's really easier for me to play around.


Cheers,

Kayra

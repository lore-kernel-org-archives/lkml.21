Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361743;
	b=hNiZs0H0fpyXPdUoII3ak3EJJRuc6p/SVwijuMnMLJ4F2jpfqcikWUL/PVg5GzV1aGGo
	 JaPa0QrRak4y3yPjh3NsktaFI2HRIkdzwx1suB4TX4XvkGhYrYIppE2/SsLs4WTQ38yII
	 rwfM9617UyH8+859q8pnP4F+2rH/orLa0ZbLLWYSkFc6URl+0BickpZFUA3EM5JA9wACQ
	 9meaOFHHLp0/Wd0mc6uR+3B/d7drtF6JwDX5/sC8sANKbI4SI6D0Wsh94Pods1OdP4fTV
	 QC2uuhWOfNbr8NAtRju0zcpE79U0ZtEdk32kmC8OVcfPP6j8EgfaXvEoNhkZxjQ/3xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
	b=Tkjhl7LRP6uHyEqhKHILmbG7VZPF4rEKHcqDo3oXueCCUdQ2fc6CxJ4kvWA4qKWwFkxl
	 fJLIWHaUCZ5mgR0xZfbMgV0mGY6qbMjpEuKFB3ubQEKQed3f2bLxaJpv2nOIn41zIiyI2
	 gQvHteU/o7bOXoi3ziFW4MGUnmvpySeam4OdCVCYALbtgxEMe78PBqCpZaZoxJrm25JXJ
	 anZdrhI2Wk960Ev3yc7EcIewZr70NS/J7sdwJx4zLwzYCFIlwL0omxK27qVntNqTXujz5
	 6Ah3DagiGipHURO7vMKvYwyNR6HDBEDg1K357/KVEuF0e84XfWN98ePIHnfsLOhCU+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYGwd3bo;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF18606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF18606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYGwd3bo
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so759469eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796361742; x=1796966542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
        b=eYGwd3boeEX1HJfWBr19M+AsrIpYnaj2GENKJP4a/iX6OK/PyZgP3J8p5KDwOWKDAH
         B0HV/Ju9g2O5tNTw4lz5e2ox7FOASn7y7OLbj1ZwLBssQiNiRVZwHriYLmJgAwKuNLTy
         c7FTQfKapmbiMv42XlPMIvrWASQMAIzgp4rcgq/IS11kdBnkxapITuy8gGXRq+UKIRQU
         2AoxRCtLWKW2tcoIsRKSI6DgqhWTPOfwIUGvvWj9kmZxdZ398BAUcvSnZN6km9w7au5K
         VC/1ccpRqkjVO4ojolWELCj+e9W7xXwoWMQvrs1crHuaw68mFEVzvMdYlwKDpGij2KTs
         F94w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796361742; x=1796966542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
        b=GYdq533cBsWvg8LUtDf04etuR6dLMw8kRFJRzLDnb1oRMg+L1RAtQEOsQHX+poLHxA
         jgO3EsbVqR5Sxd1j8TUan7mFyCRORap/RThkh+iwK3uSE3f1twr9qHJgLV9OsMTcZxWT
         ec3vYjYPrJMVNVOvADcJXsep1tlchLsUYAO+XUrx/ETx2NmfxBMlrF5NR6MSJywI7/8q
         vpo3waP9z9GcC/qDE0/hAjwHbBsdqK3fFgTzLYwY5l+uODxGYlcQsjdg4jGWPL8USmv9
         3iDusGS5NXli4jJZV/or5GzWHlSeJkROA0XZbQn1+JnkuCk9oFODzOwVWYAh9MCrSvAJ
         VEAg==
X-Forwarded-Encrypted: i=1; AL+hErEXMU6EtxitSDmIqKzBK9BREhHoCkhqCoivMRRIvUG6iBODGe5NySsKAVStCSvPniBDyl6dP3p7l8cZkM4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EMYSPBeZNCAFemh/dWTHxqrGjJQ4CW7tq/tlSZU5Qe6vpBgWJ
	Etu8cijd5YTZ42J/+t9hBbR3niusesr1fKsIi4JGmuaVXFSSEtr7UA7n
X-Gm-Gg: AZFdTZchYLCcTBJoW3RFHkt2e2VJ7o7wV9jTRHgJMRg/KSCiypsjzlF/kq+dRQQ42g7
	yiA4Cs1mFcPTfHYJaFUYlPfsEzcXavYQntsXaEkbHZyfK5cQb1aOcyx1IL3Iwh9Fdk2s98/sSbf
	oPFwoxh7/NoZm4ZpnxHGaYmxKTfXYm3ZTJu5kZpnF/bCED/8F6Jx0rIqP2hqkNLPlRYZEgfi72N
	U0RWQR5nnb/bFRuwv8xNhr+NSNQ8ibWOrQN8yOajRqX87VcBVfHpzFy5h7okti1OMB3VHQIHDTH
	QWxjoOA2RoaYqD1yx6l7iwMsZ7aZQlR9I2rv072XVC+RwN865KmYfmWG90YO+p1cCoZdoFtERUW
	pmv6sReNw1TWLkEHWdqwWbG5pZetg/CyMApGx2S4EpXDdXEst9lEzxidh5LuK46MN9Uqn0eZKsc
	m8y95+/1rvy63f0HeS3VtyDZPh7OVw+Wx5pzHIaHL7KR8o9ubj4ALM1qVQY/wVbVBMquDyyfaVD
	3XEFNwqB1QWkoPXdXAzc0uksqm+k2dcQCsY6N7ZVATXL0tWH9bDRc0qaJteH1l0ejszk566/Xww
	1LWzSZv7rtUft1EG/KDnIGIOc+JwFqURu2wWHhYY93ZDuqc5w+NggMPfEmnimGAINw==
X-Received: by 2002:a05:7300:339c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3875201916dmr1150953eec.4.1796361741997;
        Thu, 03 Dec 2026 21:22:21 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm3933330eec.0.2026.12.03.21.22.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:22:21 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Andrea Righi <arighi@nvidia.com>
Cc: David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Shuah Khan <shuah@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Hui Su <sh_def@163.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 0/2] sched_ext: idle: Don't stack a sync wakee behind a higher-class task
Date: Fri,  4 Dec 2026 05:22:13 +0000
Message-ID: <20261204052213.239229-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120-scx-fix75-v1-0-254f782ff9b0@gmail.com>
References: <20261120-scx-fix75-v1-0-254f782ff9b0@gmail.com>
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

Hi Tejun, Andrea,

Gentle ping on this series. It still applies to sched_ext/for-next
(05fb9c3599fa).

Happy to resend or change the approach if you prefer.

Thanks,
Hang

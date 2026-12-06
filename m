Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543931;
	b=TPHUUKnkxR8Bod8mgl8Z1DMHZr1kPjpugbLBpU6VOLQdrQNZQA0KoI0SHdtZwq33JsCv
	 qeMgTsXicnDfRh+HMBxdORSjsgN5yd6t+IlE7WjwRUO4A/7iQIMC8vuau/7Y9zCp9QLVt
	 7YGMjcrRFMCpUBt6nIfWPR3lE7VnmJZYphj9l1z842OYCFIkVUPVR9k/W5A+tlgmoXEOR
	 5IpAUpnViJlWRtRnlJRgdV87VytPMUhmWLfMXDsps4t/ESmDbRaPLHP0YpBP2vnkLwkuc
	 l/BOTop+eMpi64Lb6UwSwN1JNTqpnBImdAQBEOnTmxgE2YWXJuO+54o87AcPEFrV8Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=96fFkVeW7ZBwsbMGL0yLOoJPRu+l7LMVFrL0SlBo040=;
	b=ZxF8wh0jwpHRNvmuxV63Xli8oDWJk4U+2U+v04ZG1xo3Lg4/WElms503LjHmDM1GW9et
	 bJPcn6jyuOBlSwV+0uLL3hUYB2oLzqhP81Qa96jdBlKHd2jpqpURyAVbyg2L6RYnug9jq
	 3hjEa9179L0YvjwYTl4rX2zQBy0fj57CM/ZyeXHN1OdZbak0gwOFtEDQ5piTk8lS4+/mJ
	 qUphWppRNomgxdUkH5acYu3FxkzU6Xvv028xzvH6rqtr5DEFQ2mspNLyXXjXRLPBnDaQb
	 isBThtEthchQf/MrKff8Hs9TIT+dN54wZpVgMQuwBTkKyp0UYD4ZGErySCTlYLLaWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=LEqyrIeq;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB16606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=LEqyrIeq
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385d8a00598so3272497eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796543930; x=1797148730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=96fFkVeW7ZBwsbMGL0yLOoJPRu+l7LMVFrL0SlBo040=;
        b=LEqyrIeqxvACpgoXLe7DRnWv6J0pnWixtpJ7UoSAAcuVA/EIhWpG/60R8UDD7UwWVu
         Hpmu4uYNI8CxVAO44f9anNYUMEihWy3FCp92LBFf5woKpjf0V0p9WK+sBqhEDBR0iuBI
         RY4PNxtUxtUrhQJDXUZ/ki+IegOlc/TdSWVRg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796543930; x=1797148730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=96fFkVeW7ZBwsbMGL0yLOoJPRu+l7LMVFrL0SlBo040=;
        b=FrJNNhcVGxifPCA3T2TovnRUPpa/uuSgDcqWXVUJtPZWP9KOM0Y6FCvNyy77Ru5th2
         qKqzvOlHjRGHM9bZ6xaFBE04wIAGVJ9mco2Yf/d3ijtPF1IF1+239gImRjzta7LCEhzQ
         1D8MR30SYRcSgdQ7f6Cq3l5RsOg7phJ3Gsrzs4a7r1P2+zjT0cmqXyn0AoZUL3jilpuj
         jVoBDHohfBTGJjW9dHWmSveXUtTPZCa575KSI91aku3pR1/0TiqJn5dCB8M2+RU4/gSW
         bpFu/nmHTEgXtIGgXxQ9hiTxXJ75dEvU2aOtJHIDWYRZ0yWDl65mUmNCPIrMYIiMmeZt
         xyHg==
X-Forwarded-Encrypted: i=1; AL+hErH+aj38DKcAkw5aoeIzskCbqK/cQEmznRMK10hl7y6Yn7ayG977qp0gnZeilwOsjzi6w3mN0K3DiXC84kY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFizgkTrmGg4hSHKhMgtF1GJay9NiJKArxTbykc76Guh329EBPD
	0AQnAhy0nh6LRwckPFDS2zn9bbHC2Nivz1N7NWEQJjGPA0J71MnW3vn6j008qxhQyQQ=
X-Gm-Gg: AZFdTZfKM7s6aD8DuH/mf8GikHjHV1ngz+HluDDdMhtgd9wwBExQSl/q/uZbNxzil5w
	eMkOkPCSDljWVjmy0ipTqIwHk2XQDMPEEWd77+KJtqvDKbd60nKViCSJQyW2JTzrbARxOZIjsSz
	c6stcZvvy3eIpCdNI9CjG2fE0NOmK4ry2/l5gX+gQ5Apvlme/8AuA4DoaIUyz85VuraQjuWREMT
	WwfQMI8FzBfckNzj3r26QdtT+RSIk+RNxICI+foSJSsMwarAuuraNtSJ89opsPOT4tlAXohAfo0
	sv9n1HTdufRfXx7Y0NWctUEXy8qEiJS02VNU86egWfL37T/5hPllwyqCXiQDt05w37YPdxJDLMA
	oSKcne6Q1NTuS90eNeT+LuoAc/u5qcwxsSljNSrOFa9CIAaw7l/8Fjd7KLfhUWOTaBDHbbgAcOx
	VqBJMWK7G+zRN2oJyyFjD7SUwUkulfFmxXQ5XNIDqhnvz05QgoFq7zqoLUe0wd/ses3r1rnxZbw
	o4theaRA/aj+oGtIUdUyaQCUQ9aozn6IXXYMgVfNvEKufrlvLvBCs3k9mrXJtMgPkgo3BdpDaBb
	xpRR6jaB1/+/Estqlaw43gxM7TcbDKnbkxiZOjxR0qsWFIPoH9cs2jlrVeq4B9fQSBliaKWNVo/
	VgpBIK+BkYItwpDKnilwYiSuk2rjwfqGcXhEKcvCpi1PC8JPKXlf4Skap4KugfWuO
X-Received: by 2002:a05:7300:148b:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38752164a67mr9478308eec.15.1796543929719;
        Sat, 05 Dec 2026 23:58:49 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm30551832eec.19.2026.12.05.23.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:58:49 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Long Li <leo.lilong@huawei.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] xfs: bound the attr node entry count in the other dabtree walkers
Date: Sun,  6 Dec 2026 13:28:44 +0530
Message-Id: <xfs-attr-node-count-cc.20261206@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206074739.958022-1-piyus@iiitd.ac.in>
References: <20261206074739.958022-1-piyus@iiitd.ac.in>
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

Adding Long Li and Aldo Ariel Panzardo, whom get_maintainer.pl names
for this patch and who were left off it:

  - Aldo: the patch extends your 3df5e5aaa3bc ("xfs: bound da-node
    entry count against the correct geometry") to the walkers that do
    not go through xfs_da3_node_lookup_int().

  - Long: the xfs_attr3_node_inactive() hunk is in code that your
    b854e1c4eff3 ("xfs: close crash window in attr dabtree
    inactivation") gave its current shape, so stable trees without
    that commit may need the hunk adapted.

The report this patch answers:
https://lore.kernel.org/r/xfs-attr-node-count.20261206@iiitd.ac.in

Kapil Vaswani
Piyus Kedia

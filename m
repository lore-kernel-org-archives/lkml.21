Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595277;
	b=JqlvEEKKDu44QDjDvtlrSFgsvr81t4vhUpWrn4CIuh61plK/2rBY8cnKP5uvAp1BVIL3
	 dFN2za+8qQAe9xoq50KHs/pBxZ9Vs/Hfh/DNe3gnaQmWobuJgmf/Rjb/SBSImwHAJMQrh
	 E+0TKp33vXMtcpWZbl4+9noBb5E5cFADPUyRvgnoQHq8W4h3oZt981GifbjBriWkibyAJ
	 Ip1cxrYBArfJX0P6UdQMuoQFlNBHS5k7WXKT5ECnC2n/BUlud4zY1JKHiVLhwfcWUM7uo
	 SdxpSKitTYkTOPiTu6Gr3F7pllDiUlTQ35JC5ILJoAJsn92mE8eMQtcH7xSjHTjvJeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
	b=bCG8W8IvszGa9JO3VflSqFlE7bSoAvo7VkUTIiwRNN/BH+qmkNBHtTLbUQZ58836BvpW
	 dh61oCaUeVpbYSxYkTxwsx3jE95gS+AZIQ5j4DKP3i0hZsVO/xAL9R/K5dxReQbxzjNen
	 SiQGljnrGipTqAtkcFAd4zIa0qGVDqVEX+QtEXmoXDLA95E1uc0QYx4VoHFMaAnqKFK36
	 E2PoYCEGYQYvbnvfatj7F4LCOWZW+NuLvveN+mkLcmPOGVsGUc9fO4UVdyhLT81KlPCWG
	 mLUnOHho9lsmgFWuyaBlupwJmrAXWk455w7vMZ85AGEFTW67LcFSu9ou4yslWlFmiYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ppd8Aeb1;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFB8606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFB8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ppd8Aeb1
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso2639707eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595276; x=1798200076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
        b=ppd8Aeb1PBwQrqSLqm1f8bPlft3bQqutUH5zusJOSDMgjxPl8/YAOzg4J6Ob2Ci0+i
         ueWFON3VMAqrjxyHvS1SHOKJygXVLiYpucPTtAuA2SyEAym2uBgirU4KvlTdCmtXsw9i
         uvqmT3keOLkk1BeY+CbmpxckwUmI9mFxiW3NhMkuE4mborK+pPhQc36SLayOzQ6MmidX
         VPtgNHqOMOlgv3xgIkUkJsIJuhVv9nGZnCUX+AnENvawQgP4tL7Ym78QS7d1xe2lqsWj
         HK+NsFlEjND4YJQYSx4AyHkA7uZH9+yEzXzrhcuRXQtmOuaRjbQ8YMdDQK57xziUtLn1
         QdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595276; x=1798200076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
        b=NGek0Axvqu+khQUqTsgRbvTQRphwmMGz3Et+Mt62pJ9YwSVKebIL63j3vJoh2wnAXv
         pUr/1NmKFJs4CbCqv/b16Tk/ZR/cPb6EQ6v7tWGVSTyWJNOdZM7XAGfGP/OYNkJVerTA
         UIjqyzQj1zdhNo0i5xZkwelUL4NzfP5SRLuAAVRO6k6cnotwCuJl+H+MWHbhhC7Gs/Th
         gFHfvxx69WCce9Ia02SR0kXi23SEZhVw8uwh7zLCwWjosXiRcDIJvs/9MyL/HCJ4vR+h
         TB6eodivlFqCcHb6F3JHtzb8ACo9khzVbss5vLc36TxnU3kEQJt7chy+HntrCbhoYZPF
         vIKA==
X-Forwarded-Encrypted: i=1; AL+hErG4Wr0cGwHPDXI3vy3sXCJSzA77qL9pivCyXkS/1ZfWJBpZ9wfukTo0V0z6ioN5J9/FttALyDnEPvIp3og=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiC9GG2s4IFOsGxeJEJFam1IytHNVO1WMGFTE5oNQSXtjrgveo
	Mn8XPHfLSglf4YmnjGGq3VJM9rLV+jsr1z4FP9YrsFudS7w+WDCG7LG+oT1Vy9jeC74v
X-Gm-Gg: AZFdTZcrMj4bnW3B+lV8zD2N4wCuEqtZjIg0A+kSjNp4aXSPAN9e0UalCPoN5ye2jGQ
	yuc6d2M9M5fKsVVYHE6bJoT57SkjWZoeH4wnsVosMKV8LFIl6V/p8YoKWxUcXrGS0ir8QeuuPob
	FgISJRCJKTvy3tyVLcBZfHdXB9cXfgNIZDHv1CYDM8K9HbFfawFBtdzD8F/4vjgTAB2fWs7f/eR
	8A/XpULlR95qyN5PWrhJaZaX/Y2i9d8TpQ4Vw6C2+hFhPGFG1MZx4yp4BDkYWfxaDGQf/9RIF3A
	JlZppQLBTg2/BKXYAHu/tVBvzHb/2en1n4gUrDZ1inhrf+0mIWaLfr+MxLIK7sHmnCiWwAAFt74
	HP7Gey3TlinEgMjnE+LHF0qfVweLcaX1+C5jqtT41VIHh+UWPSHgYHTINH0w010b6r5OSH3YnPM
	Q1Fm5Ud5Eau46I2L979v3eUNdUGitH+/WBnHW/C0kzewhOLgXJ3qe8NL1Yu4RN49lFuoKY55GHS
	MkDwxGXw7PhNx49DBoSmhCpVu8YXBpLv9cNOFaHBPgBuOET3U+fiy3oUQ9nu3JnjG4D5xhMpM+6
	Iq81u+39FQfIoDVeJjX9KLIHceIwgYdIn4G4PKhKQiI6+BN7p70nJNmH/g0LNwDabHM0N8vQIbO
	NhZJdtE393ZtK5d29bJB5T17mmtk3Et9L4WagPy/zTzGo0mw7Md4FyZcLX+HyuNrS8hv1X2EnXd
	sTpQc5RHU2LGLt1Sj5QRuNqXYHS9mDMuivW15NbVjhayQnXRZI+YU1c+Thwz1tULHAOP2eWIEaY
	0UlOQ==
X-Received: by 2002:a05:693c:2d8f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a725a1433mr6997306eec.9.1797595276177;
        Fri, 18 Dec 2026 04:01:16 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.01.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:01:15 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 6/6] MAINTAINERS: add an entry for the Kernel Assurance Plane
Date: Fri, 18 Dec 2026 17:29:47 +0530
Message-ID: <20261218115947.11385-7-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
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

Add the KAP maintainers and the files they look after.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f53047aa8..0946d151e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14118,6 +14118,16 @@ W:	https://linuxtv.org
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/radio/radio-keene*
 
+KERNEL ASSURANCE PLANE (KAP)
+M:	Ketan Bhardwaj <ketan@armoriq.io>
+M:	HARIHARA SUDHAN. R <harisudhan@armoriq.io>
+L:	linux-security-module@vger.kernel.org
+S:	Supported
+F:	Documentation/ABI/testing/securityfs-kap
+F:	Documentation/security/kap.rst
+F:	include/linux/kap.h
+F:	security/kap/
+
 KERNEL AUTOMOUNTER
 M:	Ian Kent <raven@themaw.net>
 L:	autofs@vger.kernel.org
-- 
2.43.0


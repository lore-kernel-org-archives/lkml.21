Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796075;
	b=2yeUtYyXTSSlpuoka2HvFnpXzY6lYXA5QcR01iw8IOJ7R3IIpCJU07Hk/6kU/4YZvylU
	 6bkI46Ct4mbKy+1CouCD5+pe5e2xBS8IiuRzgHxuDANml0BCzL55KG46mZ3dhQvWXZ5Ew
	 WAgCOxkzse1WY5tR3jhIvc+w4W4vRhHyppTZwVS6RtcUa1rofAgpooYMHe8jbuHLPyxzy
	 79JkgYxYJdvC+uaieV2Pnu94RSKCQm5ae5rLFUCYskcQXnYXpONOd1pU9i6JBNK5t+nrP
	 obhHtHSje6YTGZCTjky3IDJrwWZlzuzD2Mi6huCO2qWNiC4t4IFR+TN+sTuTqRGUhlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
	b=dXx84Q47NznulG/6OLDaAhnIiWaRxIEsJmM0r2vVBWlwxCc1NwZpl9ZBaZtIZppJmwRm
	 /2dbPCAbrjjx+e6NL8i4cQuf2xPmhWTPTfN4p00k3DZwKKXM0hd7E4GVASx6RtsNYfwC5
	 0a6Qqfli3nBuRNQxwBCijQJxwfwsVqSPbrFcRZTGp3ufCa36CF7EZEXp7DpnxixtE8AIt
	 TJBvUmDICfDlYFIoXxcTbxdgQKYkyE+fDHgvAhiV+pRmxRANX/zda4jGSaqF+5eBz+oZf
	 zDlAotA+O9btfZ3BX0r1n9pMq9skVi9cb9dUZ6UrO1U7JwO4cDA+As5FNEFlQgioxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="agrV3Z/H";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64480606A689
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64480606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agrV3Z/H
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso14513873eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796073; x=1799400873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
        b=agrV3Z/H3i/EUI88ef1msZMbZy3FGFq0zpLenXqD8YnZxK1vPNst1Y8PlnDpZxzBAo
         FGUct2+1UzAg2iAVhaaurBSr96J3v4zRdtSzXGAMpEL3T5o1tL3/AvRAxmTUMW57cr+m
         eKbhJOPfvVR5vN65Z8rCjIAdv0oBgWqITQZrZqupgIG/WVdjaphVDC8mDgphsuryema1
         NdRnD6+1T3QSmc4008+ozkhC/j4R4jKlQqSSSlGBmTnRsmLveCHSAyo1/CRZG03eP8RC
         iOONHvSYREUBauT2mxOmEEDE3BZI3ybHaCHChY8rO1aFAYgZObdNUw2uDhNUa1Y/bOyO
         fwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796073; x=1799400873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
        b=xXCXVCS7b7VDhYl4SAGIXH2ppAsdDTZ7pjDmN3ebxG2aF0UohEZT43L9DmuozdrHjE
         FDj33VIcZQ0HOKnX+5h/b7a6wiuqSW69jhKWPrQ2MLPPdl3WTxDyq4G0QH6DrI0lj/bz
         l4yFRTHfz//isU05BH7cwibbywxM6QKoyZLKGyex8wQDXyJLYmosps++Mj3Zk7f7OHyG
         4Nk0Gz4SOYoyTXDueLExpEpoid4vjk75cTenK7wBC/eXPDM0aVKqosZzd9t+BC+uExkB
         e5HPdUVUUYZYMR9X5re/nupsYtA2sIcgbLncPUmvzDh31l2qCCTEaiu1AhGYVaxAph49
         yTDQ==
X-Forwarded-Encrypted: i=1; AL+hErEQHp0sX+XxPiiTVuQNElWDlWrdmJIFSW39ktcIYBnRr1aI2XuwhpFW0JrYLACSupg/I6lQwOFQs/uD65w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLQ69msemI8N8P3tAyRMGrlEyvmoQJRHUrcqTgmsSl0mCcLzMJ
	HZbCNprhIKLl3Ih4OOWyhlEdUrsVBX5fAPwZYMo/bSnSule1BN0OENnR
X-Gm-Gg: AZFdTZfhYYF6qRtzy9ZWgPIaQHr/FcDLjTu52vK4hHTj+hUknv3fqsNR6s77/q6xS/8
	CLTHXYL4VxuGOWMOrjimObKYC6rkOe35Ib97whQTv1zE08/ktZ3uVPfnXFJ2oWK82kyw7kvmdw7
	vO1JE8jkzOFU/9gq7rmTJynVKw87i3de1Iv/MzDjgo8puga2R9/3j+tMVbmvVeLr4AhDAniw5LV
	bzhYldVwW7e3DtPr4ixFHHxDirUVguRUJwP6+XoN0x4s+3xQ5Q2ti9bHk5Fve2hCOIG7WcV5HD1
	oqJ1MQcAxkssebVHz8MF9S4B0k6hbtHwpCpXagPy0hoagpkygJ/hmbuRkuEYtjBiAj9+41YOim/
	CKKMKlFYztW9jDCYxbaJ9VC01LX0JJtW/5bu5cQMiJ8Ijz9n33lNvBXCpV6r9iTpbVN3k+AQF7t
	HYcTFstQ7Sefon9uV7mi8bDxhP4GvNiJNYC43BWPjaYMT3NtdgavS4lE/uvAcXULTnFVVjceltM
	RZP7+agIN+Sxx9YPd//65ZDoL9Z5clrKXF7fkeT3GJ/GJVA/QL2BEoa1w2nLwOJyKGfMHonPEn1
	AeL39hH2VUXQE+86mdUH47EOjjtIk4F2JQYKT8aF4aa6Mg==
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr44880603eec.6.1798796073346;
        Fri, 01 Jan 2027 01:34:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Seokwoo Chung <seokwoo.chung130@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/5] fprobe: Support comma-separated filters in register_fprobe()
Date: Fri,  1 Jan 2027 16:34:18 +0700
Message-Id: <20270101093422.1854878-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101093422.1854878-1-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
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

From: "Seokwoo Chung (Ryan)" <seokwoo.chung130@gmail.com>

register_fprobe() passes its filter and notfilter strings directly to
glob_match(), which only understands shell-style globs (*, ?, [...]).
Comma-separated symbol lists such as "vfs_read,vfs_open" never match
any symbol because no kernel symbol contains a comma.

Add glob_match_comma_list() that splits the filter on commas and
checks each entry individually with glob_match(). The existing
single-pattern fast path is preserved (no commas means the loop
executes exactly once).

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/fprobe.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 7b34a0fc8e6c..b2c039ef8b7e 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -816,12 +816,38 @@ struct filter_match_data {
 	struct module **mods;
 };
 
+/*
+ * Check if @name matches any comma-separated glob pattern in @list.
+ * If @list contains no commas, this is equivalent to glob_match().
+ */
+static bool glob_match_comma_list(const char *list, const char *name)
+{
+	const char *cur = list;
+
+	while (*cur) {
+		const char *sep = strchr(cur, ',');
+		size_t len = sep ? (size_t)(sep - cur) : strlen(cur);
+		char pat[KSYM_NAME_LEN];
+
+		if (len > 0 && len < KSYM_NAME_LEN) {
+			memcpy(pat, cur, len);
+			pat[len] = '\0';
+			if (glob_match(pat, name))
+				return true;
+		}
+		if (!sep)
+			break;
+		cur = sep + 1;
+	}
+	return false;
+}
+
 static int filter_match_callback(void *data, const char *name, unsigned long addr)
 {
 	struct filter_match_data *match = data;
 
-	if (!glob_match(match->filter, name) ||
-	    (match->notfilter && glob_match(match->notfilter, name)))
+	if (!glob_match_comma_list(match->filter, name) ||
+	    (match->notfilter && glob_match_comma_list(match->notfilter, name)))
 		return 0;
 
 	if (!ftrace_location(addr))
-- 
2.25.1


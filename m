Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025383;
	b=n5szgZh3mDLjOoXnsiyHSlNahOnp7XmuuHK5rPyOQbyZv7hUyq7Is9coid1kLzjB/nlG
	 /ndoYrSP3KNT/aemVBGq7/FA1HhshmbzneSjAd0Da790wSYyex1othcLkdabB0p+cBdNT
	 MrEmpbiJ0wSOugvT/O4OYl1Nj0MpJW+VYuLUan/Ln8W4uVRPefMvh0Sc/0Npjutbf9QrC
	 LoEF0ax6BObaEDP99ZxMid+RBLtHVfsvLE0VNhLxER4hGLJGc39atn/2qUh/3aqZhjaMh
	 2BfVTrUWeE/gdfR7dDBWRuTYGvSuccUImRQpUcxWC2v4wTGaGwp6LrbKT/8pZD7xj2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025383;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UvGaQ0spjEchN4GiLFlSpzTfCsBH8meaDjJA7Y2i9R0=;
	b=PdRJeO1rBdm/rOmhKR5R1kSJEYsQS/aqVdfnW7hu8k23tCQYRN+5YAE9M7DpVXz243P7
	 OWo+l//Izyt6J7wMjUHIq81eInqUCH3OC3EHeHTbyni3h+Ym1DgudEQDJ3VCcYRGFtt+q
	 l1yioBZ1WLe0NtrohrkV5KC6z6CBO1PJey3UuIgmRgNCw69Snlxf4g9ZvzCuLZMpB0bex
	 0d7soqeMLUNZ+d0AWUaG/UIaGyNy+qwjh08KLHUwFhzo3S9AM1hc3WwS7al5kSR9iEokW
	 9svUcZacyS1EoOsjQn+qTT4rWQqnv+mSuXF3rQWDb7xLmzc8ZnKvs0/qYuQ51HAG1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RB50fdJj;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF08606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF08606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RB50fdJj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797025383; x=1828561383;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=UvGaQ0spjEchN4GiLFlSpzTfCsBH8meaDjJA7Y2i9R0=;
  b=RB50fdJj6wYQfHBXspNtDzguzI2E6duLYgZcihqqX7RnovJ0pgHVAJr0
   TY1+CmE+GXGFBhdWRt90mvsNOk2v9ras5jTMmK74kNYZlz1wSF8p5xWzu
   7GkIbxZqQhyflobBuBRO/a8HMzuNafoa7/6RI3T3yiJXOLbVD1Vu6aAnw
   AqeZOrf6AGACsjnXQOs220hEfPLFXtTbGMWyLkY/pTOnKjkFKrzlMyWDn
   inYiWQcL6sPTJ3AFYFDnidiumaia1hVI7MXyxd2xLi7ZlgZR+Kz3VRNIn
   5IV+N1epWqAFN3+aMFC37AuqwmchHeNkIhEYsZ6krxdMX/2+uSbLG0OqI
   A==;
X-CSE-ConnectionGUID: wFFoYIkLQpmVcvssQ4+JTQ==
X-CSE-MsgGUID: ws50wH27SGekgOJB0VoJmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5978060"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5978060"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:43:02 -0800
X-CSE-ConnectionGUID: tMBEvlBGQu2XcxODw1LmCg==
X-CSE-MsgGUID: q9Rk3t/oQce3s54wYpgV5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15753146"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 11 Dec 2026 13:43:01 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 9129399; Fri, 11 Dec 2026 22:42:59 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: linux-kernel@vger.kernel.org
Cc: Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v3 1/1] pstore: Use match_string() helper to simplify the code
Date: Fri, 11 Dec 2026 22:42:04 +0100
Message-ID: <20261211214256.1687283-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

match_string() returns the array index of a matching string.
Use it instead of the open-coded implementation.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---

v3: left headers untouched (Guilherme)
v2: fixed typo (LKP)

 fs/pstore/platform.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/fs/pstore/platform.c b/fs/pstore/platform.c
index 1ad6e40f4952..62a7d9d86b17 100644
--- a/fs/pstore/platform.c
+++ b/fs/pstore/platform.c
@@ -130,10 +130,9 @@ enum pstore_type_id pstore_name_to_type(const char *name)
 {
 	int i;
 
-	for (i = 0; i < PSTORE_TYPE_MAX; i++) {
-		if (!strcmp(pstore_type_names[i], name))
-			return i;
-	}
+	i = match_string(pstore_type_names, PSTORE_TYPE_MAX, name);
+	if (i >= 0)
+		return i;
 
 	return PSTORE_TYPE_MAX;
 }
-- 
2.50.1


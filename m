Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181343;
	b=FnaOcgPAKj+NvMbQuF8KL+uwRB5pFC32F25ruIHjyacBZ4IvfPFr9APuG0/PceVleRmt
	 M235yY6JeNmmJpdeC+S9N8ly9RR3OXx0em6mx9PzqxDwDlc6fNGXfNtXx5gg1gl8UX2an
	 +9cM68pHR95vk5ntuEFJ/CM/W1+NHMpJdMbHEg4OFwqfeVFH/jJXtkREdiv7rRD9pEhGo
	 4kqFmQ1CkXsTPajApLJQ9zUKgTGjkhsbhAJxWEApFKbADHPjVBlCr4cJYJL4XyXovY+/C
	 AgMkufXGtpOXxflUukYCQYAaRo7luX60fDby2s6QWDCyCVpdfPzw6A4DrPgpioMZZ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aW9mPM/5RR1qyjGS0roSX7SmO1V3F9Ye6hQOwR2kpTY=;
	b=2MCViEpjmd/IUy4zahuRACEHyU1RomeqTzMyT1VtpOKX+CSC7xTwEoafdfMNElO3QJ8+
	 1IKLsjXsY3UUabqlPZJ7tnCtZy52ZcVPjJxTr+07QmXehu2lY8vkn2B6K3FMZ2UxQq4Gl
	 xCR4J+yTihF3IA0yh5TF0UiZ3bgXhw0AFnIm3S6BamNXXxA2yn+MVZvlfWhBiMt7dzCmo
	 ZWyJW8/ntjU8U2DV8kDuP0fFmeWglKdSCNlGx9xjFnsAz65MqsW47THsK+y517zPs/CbM
	 Bau3WYW8VXCgWMJkqpnlBVzviz5goYFqzb1OJG/S8kMF5SfWnSQZj+k8yXHGeBUlbWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUrKrBdp;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D966C606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D966C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUrKrBdp
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so130980995e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181341; x=1796786141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aW9mPM/5RR1qyjGS0roSX7SmO1V3F9Ye6hQOwR2kpTY=;
        b=FUrKrBdpJUN1Sqf3DORNc0nd6btMuZSyKzZrsI/TsFbZExv417miGokrV6PCU8wlh6
         aT13vtF4kq+v2XK40hPJNa99t/CsdLxh8i6W3ov33uCANv4EWy+lU33dDSUnWcw6pFXp
         0cm0BQoJsMmimtYqffkze5c5jyMdy6HdROwHZMdbm3m9dABtfMdDnuqbBUNYB/FQKrLn
         mICGdXXJJptbhZl21RqPzvbfJrSPv+tVXARrPs3+B6ZoKJgw40zzpqdW4uMiS3ikrlMl
         OwswhV/TvloC5gMAZaalvb8kkeaHm7zKcgdvxTRtAs+NoRaiAkCch0l4xsEVR4dJZQE6
         GUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181341; x=1796786141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aW9mPM/5RR1qyjGS0roSX7SmO1V3F9Ye6hQOwR2kpTY=;
        b=Gab3LvQ5OxfmcVapCOjvqFbho4jFcGqfeycqed1I+agTHrxYVJ6P7p+z1DRyDKQ56X
         uf4ET1M5F1wSzU1PNdLh+vM0ANXTkBoCToow7sW13gGTCoNfjryAxvg5rmMtG2S13iyE
         oCcOkazYdeU5T4R/yt0cHoltS/ZN6AhBeTwfa4xD+Z2MuAmwcm4jSJI5fsHgZpDYUS6D
         MGQrBYwYkNYPqXxO7dE6gxr7+yjxWRERDigADGU5Os/nYAroOnw+MjSmBJX6PSyluOOA
         nDVY2477oSA7p0maQTCf1PpSm3ijQhJXr1RBviDO+1FcdU2ameF16Z7xrCB/sAvs/t6f
         eklg==
X-Gm-Message-State: APuU4Z9Exvci8I3ElYR18Epm0vHsFYqsW6xI2AIVf7Nz7p9mJ/Npm2eA
	eTQ7REHUC/3jqMuwzlFi5wHGUodIp3UeZxlGsXKw6axzcopZrecHcy/7aoA/FE9wq6tTrxXj
X-Gm-Gg: AZFdTZcjb6LcPvPH6UEyUuLTxTDts3tMiGmiCXw2wbB4NQ9uWvPuhX/TmsdME7KebEI
	ykKog1F3Tz/HiW7IvblsRNwQC40QhIhDYQkpYtCc3gS/vprgTAa+RH491kEjOM2EefUiEoBJWU9
	W1xpOMNQmwYDr++FAeElz1RGbUwVOBpaclRaodVRgzK/O8WSr8HC0hPLzcdms/cUnsv2xQH3oa2
	yTybub116Qz+DqUjcLQoX01sOrZghBGi0QH3mv251Kf2zyLHF9Fr4sc05D+QnqekShtNx1X/vqZ
	9GjvRLnwPmjfjSbozmE0Ce0LbS0tq8uA4SmCoL9M/ic2B6UJ7eiquSKId19AJqRzbSVjtyttQbS
	XhauEr2j2rSEcV/ikOO/1mJQuKoFmOVrxzzVm9vhrL/d+4REoUjUkBvLOrcLg6P7itXmWSK5Jcb
	cejuG5UrqnYyQR9k/PeNcGv2Wdac1TiAx+TYQ9tvuE5/o7sOmF0g6vPtPb8bNvYk7jPGN4rgU82
	NxRvN7wJtXykAILp4nTWQ+k/EP2E4vssLU69z35brSLCnjdUrJWRZlI84kX9rq3zS1g3DmzscCK
	fu80jaTi1a9qvO84NDqNVk18bWYk8+XzXlODDA==
X-Received: by 2002:a05:600c:8b85:b0:4bb:d8f0:2090 with SMTP id 5b1f17b1804b1-4bbd8f021demr2806525e9.16.1796181341276;
        Tue, 01 Dec 2026 19:15:41 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:40 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Tony Luck <tony.luck@intel.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	x86@kernel.org,
	Ben Horgan <ben.horgan@arm.com>,
	Dave Martin <Dave.Martin@arm.com>,
	James Morse <james.morse@arm.com>,
	Babu Moger <babu.moger@amd.com>,
	Drew Fustini <fustini@kernel.org>
Subject: [RFC PATCH v2 02/22] fs/resctrl: Define the kernfs_ops as page-size variables
Date: Wed,  2 Dec 2026 03:15:05 +0000
Message-ID: <20261202031533.1665444-3-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot initialise .atomic_write_len in a static const
struct kernfs_ops.

Define rdtgroup_kf_single_ops and kf_mondata_ops with
DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(), which keeps them const for fixed
page sizes and initialises them from the run-time PAGE_SIZE before any
initcall otherwise.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/resctrl/rdtgroup.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 57ab090072c2..68f45ee82ff8 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -329,16 +329,17 @@ static ssize_t rdtgroup_file_write(struct kernfs_open_file *of, char *buf,
 	return -EINVAL;
 }
 
-static const struct kernfs_ops rdtgroup_kf_single_ops = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct kernfs_ops,
+					rdtgroup_kf_single_ops, {
 	.atomic_write_len	= PAGE_SIZE,
 	.write			= rdtgroup_file_write,
 	.seq_show		= rdtgroup_seqfile_show,
-};
+});
 
-static const struct kernfs_ops kf_mondata_ops = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct kernfs_ops, kf_mondata_ops, {
 	.atomic_write_len	= PAGE_SIZE,
 	.seq_show		= rdtgroup_mondata_show,
-};
+});
 
 static bool is_cpu_list(struct kernfs_open_file *of)
 {

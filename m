Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097686;
	b=m1mwAxYBulBj5pWnD1jRdk5Nq8pjPKGTij6TZV2j2OHnVxhbeMY6vEh5EI51uKagrjHy
	 TFoWJyIm5dTKrJEbJD7ilioB1k6yZGJ8PIxNOhrdBSTT8Gy18Juxh6PVjcTlirs6N8gNW
	 pJ3RoqidWsfYmasW6cI2uXDuzXKJ2gzpG1RuQ0Snzp9LiLokaSuy0UBOgqHEm5z4j4SCK
	 mdSCzZKJkJ5k+JYhHR9Iw1gon5CexproqUcZQXLDcFG39hvgMQOVfpPEB0qL6X8dqA6DF
	 adFRvyxqLG5A0lhZjAXTisMx6V0DhI4yD/KXtUiZOXN9czYBmvYVnO9+uHgrTr17V6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097686;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hTlB+gDjIQNicS1pNDe1D/xQ6ZqlKEZirDxf6CViCVU=;
	b=Is5a6li47tR1PHreBBWB0PzI+ny4o5orRdz8aE7Onw5KcQf9OYDmy91z+UZ6cwJUhse4
	 ZfG/SQNgOpa93tzGF0Zart3W/BiW5WFiJGGdyN/0ciGUHITqZCbgvAXnBBq7OJPC+jDIL
	 W1veIVIR19qg144yZ/iCOxenP2fMyDZc0N18hHUP1Abq3/UKhg6To5+O0rv7dh26XTMaz
	 aah614Fi2j1+57wnomxp7Oi49YIJwui/cV/A2fXZz7dIYQMtpcqhhqxQFoWgdMDtVcQm3
	 LDX5KAHBhhaBB/soKZS31ADzG9cwLevRPaMJqUUBLfI2gGmMfyg+sScrJ8hhrmjqW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZDz3TUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A5E606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZDz3TUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A50521F00936;
	Sat, 12 Dec 2026 17:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797097685;
	bh=hTlB+gDjIQNicS1pNDe1D/xQ6ZqlKEZirDxf6CViCVU=;
	h=From:Date:Subject:To:Cc;
	b=WZDz3TUADBUsOPqRpm84gj6f5OHM0eBr2hY0BYZi1+/ZtU+1i0QQuI/419PVnPCoX
	 fwU0dhrCE3j8cSbALTiDKA0tHiItmz8gWe3JUL9nZ5p81UtHm/JIg0pg/JCFyPmAvb
	 qHMGFPDCb9l4iOUW98LZmzGZu8kY1y89OwXuSuzkK1x31jrWWH41FqwcjWwuIytT2E
	 SrDca0lXDh1YmyCaxcIlERAHX58L+TTD3d5Z4P+gsekncouZC+KkreI1Sn/lBrebvI
	 r9yC1z1QTNXDtRZ71YAANe9u+2R1cNeikWsCOnfu13yw7NjPWwQ4LVg8zXQqnHPTEj
	 O5SrofQmrk/eg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sat, 12 Dec 2026 18:47:43 +0100
Subject: [PATCH] mailmap: map old mail addresses of active MM contributors
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNQQ6CMBCF4as0s6amLVikK+5hiCl0hFEKpEWiI
 dzdgGuXL/nzvRUiBsIIhq0QcKFI4wCGyYRB09mhRU4ODAMllJZKpLzOuLfUezvdvOfuci7qDDE
 vnIWEwRTwTu/Du1a/HV/1A5t5R/aioziP4XMcLnLv/tmL5JIrp9NcpyKTWpRPDAP2pzG0UG3b9
 gVxIwJ3vQAAAA==
X-Change-ID: 20261203-b4-mailmap_mm-d859b4ee79da
To: Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Breno Leitao <leitao@debian.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Chris Mason <mason@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Christoph Lameter <cl@gentwo.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Dennis Zhou <dennis@kernel.org>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Hugh Dickins <hughd@google.com>, Hui Zhu <zhuhui@kylinos.cn>, 
 Ingo Molnar <mingo@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Josef Bacik <josef@toxicpanda.com>, Kairui Song <kasong@tencent.com>, 
 Luiz Capitulino <luiz.capitulino@linux.dev>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Oscar Salvador <osalvador@suse.de>, Pedro Falcato <pfalcato@suse.de>, 
 Peter Zijlstra <peterz@infradead.org>, Rik van Riel <riel@surriel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Wei Yang <richard.weiyang@gmail.com>, Zi Yan <ziy@nvidia.com>, 
 Pasha Tatashin <tatashin@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Dave Hansen <daveh@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=19432; i=david@kernel.org;
 h=from:subject:message-id; bh=hx7rxCNth+GZ/VB8OkLurb38OPaeDWlIoV5VT+/Ccxk=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLJlO44UbtqVo68dErfB6N7XWJWVUz7FeFxyzN/791zZc
 2nBj7v9O0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZiIphnDP2X5+pd+SimhgtIu
 JqelhIsSpuhqnn0huMBQ6nngjkCOXIb/TmUbb6YdnV+eIbUw/+M7FYmH03caXJ6wojft8//zb9U
 E+AE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

We are missing a bunch of old mail addresses from active MM
contributors. So people get "surprises" when just using "b4 prep
--auto-to-cc"/get_maintainer.pl to get the initial set of people to CC.

This seems to be especially relevant when fixing decade old bugs ;)

So let's try to improve things and add some more translations.

While at it, fix up one of Harry's entries, which still maps to the old
Oracle address.

Acked-by: Dave Hansen <daveh@kernel.org>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Acked-by: Alistair Popple <apopple@nvidia.com>
Acked-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Acked-by: Usama Arif <usama.arif@linux.dev>
Acked-by: Harry Yoo (Meta) <harry@kernel.org>
Reviewed-by: Hui Zhu <zhuhui@kylinos.cn>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Reviewed-by: Ritesh Harjani <ritesh.list@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Hi,

I sent this beforehand in private to most (not all) affected people. If
anybody affected disagrees or wants to handle this independently,
please shout :)
---
 .mailmap | 78 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 77 insertions(+), 1 deletion(-)

diff --git a/.mailmap b/.mailmap
index 3b79640629dd2..bd4c0473b4331 100644
--- a/.mailmap
+++ b/.mailmap
@@ -80,6 +80,7 @@ Aloka Dixit <quic_alokad@quicinc.com> <alokad@codeaurora.org>
 Alvin Šipraga <alvin.sipraga@analog.com> <alsi@bang-olufsen.dk>
 Al Viro <viro@ftp.linux.org.uk>
 Al Viro <viro@zenIV.linux.org.uk>
+Alistair Popple <apopple@nvidia.com> <alistair@popple.id.au>
 Amit Blay <quic_ablay@quicinc.com> <ablay@codeaurora.org>
 Amit Nischal <quic_anischal@quicinc.com> <anischal@codeaurora.org>
 Andi Kleen <ak@linux.intel.com> <ak@suse.de>
@@ -97,12 +98,14 @@ Andrew Jones <andrew.jones@linux.dev> <andrew.jones@oss.qualcomm.com>
 Andrew Jones <andrew.jones@linux.dev> <anjones@nvidia.com>
 Andrew Jones <andrew.jones@linux.dev> <drjones@redhat.com>
 Andrew Morton <akpm@linux-foundation.org>
+Andrew Morton <akpm@linux-foundation.org> <akpm@osdl.org>
 Andrew Murray <amurray@thegoodpenguin.co.uk> <amurray@embedded-bits.co.uk>
 Andrew Murray <amurray@thegoodpenguin.co.uk> <andrew.murray@arm.com>
 Andrew Vasquez <andrew.vasquez@qlogic.com>
 Andrey Golovko <andrey.golovko@gmail.com> <andrey@golovko.me>
 Andrey Konovalov <andreyknvl@gmail.com> <andreyknvl@google.com>
 Andrey Ryabinin <ryabinin.a.a@gmail.com> <a.ryabinin@samsung.com>
+Andrey Ryabinin <ryabinin.a.a@gmail.com> <arbn@yandex-team.com>
 Andrey Ryabinin <ryabinin.a.a@gmail.com> <aryabinin@virtuozzo.com>
 Andrzej Hajda <andrzej.hajda@intel.com> <a.hajda@samsung.com>
 André Almeida <andrealmeid@igalia.com> <andrealmeid@collabora.com>
@@ -114,6 +117,7 @@ Andy Shevchenko <andy@kernel.org> <ext-andriy.shevchenko@nokia.com>
 Andy Yan <andyshrk@163.com> <andy.yan@rock-chips.com>
 Anilkumar Kolli <quic_akolli@quicinc.com> <akolli@codeaurora.org>
 Anirudh Ghayal <quic_aghayal@quicinc.com> <aghayal@codeaurora.org>
+Anshuman Khandual <anshuman.khandual@arm.com> <khandual@linux.vnet.ibm.com>
 Antoine Tenart <atenart@kernel.org> <antoine.tenart@bootlin.com>
 Antoine Tenart <atenart@kernel.org> <antoine.tenart@free-electrons.com>
 Antonio Ospite <ao2@ao2.it> <ao2@amarulasolutions.com>
@@ -143,6 +147,9 @@ Avri Altman <avri.altman@sandisk.com> <avri.altman@wdc.com>
 Axel Dyks <xl@xlsigned.net>
 Axel Lin <axel.lin@gmail.com>
 Balakrishna Godavarthi <quic_bgodavar@quicinc.com> <bgodavar@codeaurora.org>
+Balbir Singh <balbirs@nvidia.com> <balbir@in.ibm.com>
+Balbir Singh <balbirs@nvidia.com> <balbir@linux.vnet.ibm.com>
+Balbir Singh <balbirs@nvidia.com> <sblbir@amazon.com>
 Banajit Goswami <quic_bgoswami@quicinc.com> <bgoswami@codeaurora.org>
 Baochen Qiang <baochen.qiang@oss.qualcomm.com> <bqiang@codeaurora.org>
 Baochen Qiang <baochen.qiang@oss.qualcomm.com> <quic_bqiang@quicinc.com>
@@ -190,7 +197,9 @@ Boris Brezillon <bbrezillon@kernel.org> <boris.brezillon@free-electrons.com>
 Bradley Morgan <bradley.morgan@linux.dev> <brads@mainlining.org>
 Bradley Morgan <bradley.morgan@linux.dev> <include@grrlz.net>
 Brendan Higgins <brendan.higgins@linux.dev> <brendanhiggins@google.com>
+Brendan Jackman <brendan.jackman@linux.dev> <brendan.jackman@arm.com>
 Brendan Jackman <brendan.jackman@linux.dev> <jackmanb@google.com>
+Breno Leitao <leitao@debian.org> <leitao@linux.vnet.ibm.com>
 Brian Avery <b.avery@hp.com>
 Brian Cain <bcain@kernel.org> <brian.cain@oss.qualcomm.com>
 Brian Cain <bcain@kernel.org> <bcain@quicinc.com>
@@ -214,10 +223,17 @@ Chao Yu <chao@kernel.org> <chao2.yu@samsung.com>
 Chao Yu <chao@kernel.org> <yuchao0@huawei.com>
 Charlie Jenkins <thecharlesjenkins@gmail.com> <charlie@rivosinc.com>
 Chen-Yu Tsai <wens@kernel.org> <wens@csie.org>
+Chengming Zhou <chengming.zhou@linux.dev> <zhouchengming@bytedance.com>
 Chester Lin <chester62515@gmail.com> <clin@suse.com>
 Chris Chiu <chris.chiu@canonical.com> <chiu@endlessm.com>
 Chris Chiu <chris.chiu@canonical.com> <chiu@endlessos.org>
 Chris Lew <quic_clew@quicinc.com> <clew@codeaurora.org>
+Chris Mason <mason@kernel.org> <chris.mason@fusionio.com>
+Chris Mason <mason@kernel.org> <chris.mason@oracle.com>
+Chris Mason <mason@kernel.org> <clmason@fusionio.com>
+Chris Mason <mason@kernel.org> <clm@meta.com>
+Chris Mason <mason@kernel.org> <clm@fb.com>
+Chris Mason <mason@kernel.org> <mason@suse.com>
 Christian Borntraeger <borntraeger@linux.ibm.com> <borntraeger@de.ibm.com>
 Christian Borntraeger <borntraeger@linux.ibm.com> <cborntra@de.ibm.com>
 Christian Borntraeger <borntraeger@linux.ibm.com> <borntrae@de.ibm.com>
@@ -232,6 +248,13 @@ Christophe Ricard <christophe.ricard@gmail.com>
 Christopher Obbard <chris.obbard@oss.qualcomm.com> <chris.obbard@collabora.com>
 Christopher Obbard <chris.obbard@oss.qualcomm.com> <christopher.obbard@linaro.org>
 Christoph Hellwig <hch@lst.de>
+Christoph Hellwig <hch@lst.de> <hch@sgi.com>
+Christoph Hellwig <hch@lst.de> <hch@tuxera.com>
+Christoph Lameter <cl@gentwo.org> <cl@linux-foundation.org>
+Christoph Lameter <cl@gentwo.org> <cl@linux.com>
+Christoph Lameter <cl@gentwo.org> <clameter@sgi.com>
+Christoph Lameter <cl@gentwo.org> <clameter@engr.sgi.com>
+Christoph Lameter <cl@gentwo.org> <christoph@lameter.com>
 Christoph Manszewski <c.manszewski@gmail.com> <christoph.manszewski@intel.com>
 Christoph Paasch <cpaasch@openai.com> <christoph.paasch@gmail.com>
 Christoph Paasch <cpaasch@openai.com> <christoph.paasch@student.uclouvain.be>
@@ -271,21 +294,30 @@ Darrick J. Wong <djwong@kernel.org> <djwong@us.ibm.com>
 Darrick J. Wong <djwong@kernel.org> <darrick.wong@oracle.com>
 Darrick J. Wong <djwong@kernel.org> <djwong@flax.djwong.org>
 Darrick J. Wong <djwong@kernel.org> <djwong@djwong.org>
+Dave Hansen <daveh@kernel.org> <dave@linux.vnet.ibm.com>
+Dave Hansen <daveh@kernel.org> <haveblue@us.ibm.com>
 David Brownell <david-b@pacbell.net>
 David Collins <quic_collinsd@quicinc.com> <collinsd@codeaurora.org>
 David Gow <david@davidgow.net> <davidgow@google.com>
 David Heidelberg <david@ixit.cz> <d.okias@gmail.com>
+David Hildenbrand <david@kernel.org> <dahi@linux.vnet.ibm.com>
 David Hildenbrand <david@kernel.org> <david@redhat.com>
 David Rheinsberg <david@readahead.eu> <dh.herrmann@gmail.com>
 David Rheinsberg <david@readahead.eu> <dh.herrmann@googlemail.com>
 David Rheinsberg <david@readahead.eu> <david.rheinsberg@gmail.com>
 David Woodhouse <dwmw2@shinybook.infradead.org>
+Davidlohr Bueso <dave@stgolabs.net> <dave@gnu.org>
+Davidlohr Bueso <dave@stgolabs.net> <davidlohr.bueso@hp.com>
+Davidlohr Bueso <dave@stgolabs.net> <davidlohr@hp.com>
+Davidlohr Bueso <dave@stgolabs.net> <dbueso@suse.de>
 Dedy Lansky <quic_dlansky@quicinc.com> <dlansky@codeaurora.org>
 Deepak Kumar Singh <quic_deesin@quicinc.com> <deesin@codeaurora.org>
 Dengcheng Zhu <dzhu@wavecomp.com> <dczhu@mips.com>
 Dengcheng Zhu <dzhu@wavecomp.com> <dengcheng.zhu@gmail.com>
 Dengcheng Zhu <dzhu@wavecomp.com> <dengcheng.zhu@imgtec.com>
 Dengcheng Zhu <dzhu@wavecomp.com> <dengcheng.zhu@mips.com>
+Dennis Zhou <dennis@kernel.org> <dennisszhou@gmail.com>
+Dennis Zhou <dennis@kernel.org> <dennisz@fb.com>
 <dev.kurt@vandijck-laurijssen.be> <kurt.van.dijck@eia.be>
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com> <dikshita@codeaurora.org>
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com> <quic_dikshita@quicinc.com>
@@ -363,6 +395,8 @@ Guilherme G. Piccoli <kernel@gpiccoli.net> <gpiccoli@linux.vnet.ibm.com>
 Guilherme G. Piccoli <kernel@gpiccoli.net> <gpiccoli@canonical.com>
 Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com> <gokulsri@codeaurora.org>
 Govindaraj Saminathan <quic_gsamin@quicinc.com> <gsamin@codeaurora.org>
+Gregory Price <gourry@gourry.net> <gourry.memverge@gmail.com>
+Gregory Price <gourry@gourry.net> <gregory.price@memverge.com>
 Guo Ren <guoren@kernel.org> <guoren@linux.alibaba.com>
 Guo Ren <guoren@kernel.org> <ren_guo@c-sky.com>
 Guodong Xu <guodong.xu@linux.dev> <docular.xu@gmail.com>
@@ -388,8 +422,9 @@ Hans Verkuil <hverkuil@kernel.org> <hans.verkuil@cisco.com>
 Hao Ge <hao.ge@linux.dev> <gehao@kylinos.cn>
 Haowen Bai <baihaowen88@gmail.com> <baihaowen@meizu.com>
 Haowen Bai <baihaowen88@gmail.com> <calvin.bai@ugreen.com>
-Harry Yoo <harry.yoo@oracle.com> <42.hyeyoo@gmail.com>
+Harry Yoo <harry@kernel.org> <42.hyeyoo@gmail.com>
 Harry Yoo <harry@kernel.org> <harry.yoo@oracle.com>
+Harry Yoo <harry@kernel.org> <hyeonggon.yoo@sk.com>
 Heiko Carstens <hca@linux.ibm.com> <h.carstens@de.ibm.com>
 Heiko Carstens <hca@linux.ibm.com> <heiko.carstens@de.ibm.com>
 Heiko Stuebner <heiko@sntech.de> <heiko.stuebner@bqreaders.com>
@@ -401,10 +436,18 @@ Henrik Rydberg <rydberg@bitmath.org>
 Herbert Xu <herbert@gondor.apana.org.au>
 Huacai Chen <chenhuacai@kernel.org> <chenhc@lemote.com>
 Huacai Chen <chenhuacai@kernel.org> <chenhuacai@loongson.cn>
+Hugh Dickins <hughd@google.com> <hugh.dickins@tiscali.co.uk>
+Hugh Dickins <hughd@google.com> <hugh@veritas.com>
+Hui Zhu <zhuhui@kylinos.cn> <teawater@gmail.com>
+Hui Zhu <zhuhui@kylinos.cn> <zhuhui@xiaomi.com>
+Hui Zhu <zhuhui@kylinos.cn> <hui.zhu@windriver.com>
+Hui Zhu <zhuhui@kylinos.cn> <teawaterz@linux.alibaba.com>
+Hui Zhu <zhuhui@kylinos.cn> <teawater@antgroup.com>
 Ian Ray <ian.ray@gehealthcare.com> <ian.ray@ge.com>
 Ignat Korchagin <ignat@linux.win> <ignat@cloudflare.com>
 Igor Korotin <igor.korotin@linux.dev> <igor.korotin.linux@gmail.com>
 Ike Panhc <ikepanhc@gmail.com> <ike.pan@canonical.com>
+Ingo Molnar <mingo@kernel.org> <mingo@elte.hu>
 J. Bruce Fields <bfields@fieldses.org> <bfields@redhat.com>
 J. Bruce Fields <bfields@fieldses.org> <bfields@citi.umich.edu>
 Jacob Shin <Jacob.Shin@amd.com>
@@ -488,6 +531,11 @@ Joe Damato <joe@dama.to> <jdamato@fastly.com>
 Joel Granados <joel.granados@kernel.org> <j.granados@samsung.com>
 Johan Hovold <johan@kernel.org> <jhovold@gmail.com>
 Johan Hovold <johan@kernel.org> <johan@hovoldconsulting.com>
+Johannes Weiner <hannes@cmpxchg.org> <hannes@saeurebad.de>
+Johannes Weiner <hannes@cmpxchg.org> <jw@emlix.com>
+Johannes Weiner <hannes@cmpxchg.org> <jweiner@redhat.com>
+Johannes Weiner <hannes@cmpxchg.org> <jweiner@fb.com>
+Johannes Weiner <hannes@cmpxchg.org> <jweiner@meta.com>
 John Crispin <john@phrozen.org> <blogic@openwrt.org>
 John Fastabend <john.fastabend@gmail.com> <john.r.fastabend@intel.com>
 John Garry <john.garry@linux.dev> <john.garry@huawei.com>
@@ -502,6 +550,10 @@ Jonas Gorski <jonas.gorski@gmail.com> <jogo@openwrt.org>
 Jonathan Cameron <jic23@kernel.org> <jonathan.cameron@huawei.com>
 Jordan Crouse <jordan@cosmicpenguin.net> <jcrouse@codeaurora.org>
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com> <jorge.ramirez-ortiz@linaro.org>
+Josef Bacik <josef@toxicpanda.com> <jbacik@fb.com>
+Josef Bacik <josef@toxicpanda.com> <jbacik@fusionio.com>
+Josef Bacik <josef@toxicpanda.com> <jbacik@redhat.com>
+Josef Bacik <josef@toxicpanda.com> <josef@redhat.com>
 <josh@joshtriplett.org> <josh@freedesktop.org>
 <josh@joshtriplett.org> <josh@kernel.org>
 <josh@joshtriplett.org> <josht@linux.vnet.ibm.com>
@@ -519,6 +571,7 @@ Justin Iurman <justin.iurman@gmail.com> <justin.iurman@uliege.be>
 Imre Kaloz <kaloz@kernel.org> <kaloz@openwrt.org>
 Ira Weiny <iweiny@kernel.org> <ira.weiny@intel.com>
 Iskren Chernev <me@iskren.info> <iskren.chernev@gmail.com>
+Kairui Song <kasong@tencent.com> <kasong@redhat.com>
 Kalle Valo <kvalo@kernel.org> <kvalo@codeaurora.org>
 Kalle Valo <kvalo@kernel.org> <quic_kvalo@quicinc.com>
 Kalyan Thota <quic_kalyant@quicinc.com> <kalyan_t@codeaurora.org>
@@ -602,6 +655,7 @@ Lorenzo Stoakes <ljs@kernel.org> <lorenzo.stoakes@oracle.com>
 Luca Ceresoli <luca.ceresoli@bootlin.com> <luca@lucaceresoli.net>
 Luca Weiss <luca@lucaweiss.eu> <luca@z3ntu.xyz>
 Lucas De Marchi <demarchi@kernel.org> <lucas.demarchi@intel.com>
+Luiz Capitulino <luiz.capitulino@linux.dev> <lcapitulino@mandriva.com.br>
 Luiz Capitulino <luiz.capitulino@linux.dev> <lcapitulino@redhat.com>
 Luiz Capitulino <luiz.capitulino@linux.dev> <luizcap@amazon.com>
 Luiz Capitulino <luiz.capitulino@linux.dev> <luizcap@redhat.com>
@@ -685,6 +739,7 @@ Michael Chan <michael.chan@broadcom.com> <mchan@broadcom.com>
 Michael Grzeschik <mgr@kernel.org> <m.grzeschik@pengutronix.de>
 Michael Grzeschik <mgr@kernel.org> <mgr@pengutronix.de>
 Michael Riesch <michael.riesch@collabora.com> <michael.riesch@wolfvision.net>
+Michal Hocko <mhocko@suse.com> <mhocko@suse.cz>
 Michal Simek <michal.simek@amd.com> <michal.simek@xilinx.com>
 Michel Dänzer <michel@tungstengraphics.com>
 Michel Lespinasse <michel@lespinasse.org>
@@ -696,7 +751,9 @@ Mika Westerberg <westeri@kernel.org> <mika.westerberg@linux.intel.com>
 Mike Leach <mike.leach@arm.com> <mike.leach@linaro.org>
 Mike Rapoport <rppt@kernel.org> <mike@compulab.co.il>
 Mike Rapoport <rppt@kernel.org> <mike.rapoport@gmail.com>
+Mike Rapoport <rppt@kernel.org> <mike.rapoport@ravellosystems.com>
 Mike Rapoport <rppt@kernel.org> <rppt@linux.ibm.com>
+Mike Rapoport <rppt@kernel.org> <rppt@linux.vnet.ibm.com>
 Mike Tipton <quic_mdtipton@quicinc.com> <mdtipton@codeaurora.org>
 Miodrag Dinic <miodrag.dinic@mips.com> <miodrag.dinic@imgtec.com>
 Miquel Raynal <miquel.raynal@bootlin.com> <miquel.raynal@free-electrons.com>
@@ -706,6 +763,7 @@ Morten Welinder <terra@gnome.org>
 Morten Welinder <welinder@anemone.rentec.com>
 Morten Welinder <welinder@darter.rentec.com>
 Morten Welinder <welinder@troll.com>
+Muhammad Usama Anjum <usama.anjum@arm.com> <musamaanjum@gmail.com>
 Muhammad Usama Anjum <usama.anjum@arm.com> <usama.anjum@collabora.com>
 Mukesh Ojha <quic_mojha@quicinc.com> <mojha@codeaurora.org>
 Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com> <msavaliy@codeaurora.org>
@@ -763,9 +821,14 @@ Oliver Upton <oupton@kernel.org> <oupton@google.com>
 Oliver Upton <oupton@kernel.org> <oliver.upton@linux.dev>
 Ondrej Mosnáček <omosnacek@gmail.com> <omosnace@redhat.com>
 Ondřej Jirman <megi@xff.cz> <megous@megous.com>
+Oscar Salvador <osalvador@suse.de> <osalvador.vilardaga@gmail.com>
+Oscar Salvador <osalvador@suse.de> <osalvador@techadventures.net>
 Oza Pawandeep <quic_poza@quicinc.com> <poza@codeaurora.org>
 Pali Rohár <pali@kernel.org> <pali.rohar@gmail.com>
 Paolo 'Blaisorblade' Giarrusso <blaisorblade@yahoo.it>
+Pasha Tatashin <tatashin@kernel.org> <pasha.tatashin@oracle.com>
+Pasha Tatashin <tatashin@kernel.org> <pavel.tatashin@microsoft.com>
+Pasha Tatashin <tatashin@kernel.org> <pasha.tatashin@soleen.com>
 Patrick Mochel <mochel@digitalimplant.org>
 Paul Burton <paulburton@kernel.org> <paul.burton@imgtec.com>
 Paul Burton <paulburton@kernel.org> <paul.burton@mips.com>
@@ -784,12 +847,14 @@ Paulo Alcantara <pc@manguebit.org> <palcantara@suse.de>
 Paulo Alcantara <pc@manguebit.org> <palcantara@suse.com>
 Paulo Alcantara <pc@manguebit.org> <pc@manguebit.com>
 Pavankumar Kondeti <quic_pkondeti@quicinc.com> <pkondeti@codeaurora.org>
+Pedro Falcato <pfalcato@suse.de> <pedro.falcato@gmail.com>
 Peter A Jonsson <pj@ludd.ltu.se>
 Peter Collingbourne <peter@pcc.me.uk> <pcc@google.com>
 Peter Hilber <peter.hilber@oss.qualcomm.com> <quic_philber@quicinc.com>
 Peter Oruba <peter.oruba@amd.com>
 Peter Oruba <peter@oruba.de>
 Peter Rosin <peda@lysator.liu.se> <peda@axentia.se>
+Peter Zijlstra <peterz@infradead.org> <a.p.zijlstra@chello.nl>
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev> <pierre-louis.bossart@linux.intel.com>
 Pratyush Anand <pratyush.anand@gmail.com> <pratyush.anand@st.com>
 Pratyush Yadav <pratyush@kernel.org> <ptyadav@amazon.de>
@@ -837,6 +902,12 @@ Richard Leitner <richard.leitner@linux.dev> <me@g0hl1n.net>
 Richard Leitner <richard.leitner@linux.dev> <richard.leitner@skidata.com>
 Ridong Chen <ridong.chen@linux.dev> <chenridong@huawei.com>
 Ridong Chen <ridong.chen@linux.dev> <chenridong@xiaomi.com>
+Rik van Riel <riel@surriel.com> <riel@redhat.com>
+Rik van Riel <riel@surriel.com> <riel@meta.com>
+Rik van Riel <riel@surriel.com> <riel@fb.com>
+Rik van Riel <riel@surriel.com> <riel@conectiva.com.br>
+Ritesh Harjani <ritesh.list@gmail.com> <riteshh@codeaurora.org>
+Ritesh Harjani <ritesh.list@gmail.com> <riteshh@linux.ibm.com>
 Rob Clark <robin.clark@oss.qualcomm.com> <robdclark@chromium.org>
 Rob Clark <robin.clark@oss.qualcomm.com> <robdclark@gmail.com>
 Robert Foss <rfoss@kernel.org> <robert.foss@linaro.org>
@@ -997,6 +1068,7 @@ Tzung-Bi Shih <tzungbi@kernel.org> <tzungbi@google.com>
 Ulf Hansson <ulfh@kernel.org> <ulf.hansson@linaro.org>
 Ulf Hansson <ulfh@kernel.org> <ulf.hansson@stericsson.com>
 Umang Jain <uajain@igalia.com> <umang.jain@ideasonboard.com>
+Usama Arif <usama.arif@linux.dev> <usama.arif@bytedance.com>
 Uwe Kleine-König <ukleinek@informatik.uni-freiburg.de>
 Uwe Kleine-König <u.kleine-koenig@baylibre.com> <ukleinek@baylibre.com>
 Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
@@ -1042,6 +1114,9 @@ Wang Yibo <wangyibo@kylinos.cn> <szwyb123@gmail.com>
 WangYuli <wangyuli@aosc.io> <wangyl5933@chinaunicom.cn>
 WangYuli <wangyuli@aosc.io> <wangyuli@deepin.org>
 Wei Wang <weiwan@google.com> <weibunny@fb.com>
+Wei Yang <richard.weiyang@gmail.com> <richard.weiyang@linux.alibaba.com>
+Wei Yang <richard.weiyang@gmail.com> <richardw.yang@linux.intel.com>
+Wei Yang <richard.weiyang@gmail.com> <weiyang@linux.vnet.ibm.com>
 Weiwen Hu <huweiwen@linux.alibaba.com> <sehuww@mail.scut.edu.cn>
 WeiXiong Liao <gmpy.liaowx@gmail.com> <liaoweixiong@allwinnertech.com>
 Wen Gong <quic_wgong@quicinc.com> <wgong@codeaurora.org>
@@ -1063,6 +1138,7 @@ Yu-Chun Lin <eleanor.lin@realtek.com> <eleanor15x@gmail.com>
 Yusuke Goda <goda.yusuke@renesas.com>
 Zack Rusin <zack.rusin@broadcom.com> <zackr@vmware.com>
 Zhu Yanjun <zyjzyj2000@gmail.com> <yanjunz@nvidia.com>
+Zi Yan <ziy@nvidia.com> <zi.yan@cs.rutgers.edu>
 Zijun Hu <zijun.hu@oss.qualcomm.com> <quic_zijuhu@quicinc.com>
 Zijun Hu <zijun.hu@oss.qualcomm.com> <zijuhu@codeaurora.org>
 Zijun Hu <zijun_hu@htc.com>

---
base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
change-id: 20261203-b4-mailmap_mm-d859b4ee79da

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427804;
	b=g2hdZV/p65PbR//t25Fc/BTfu9YDMthHGKtzXMF/Kqnt6zPlvy8b5K+Afj2fvHhPcydf
	 srwdCdX1hwp3EKzSSzTAln8s3QpDm+XdoRyE/sJ+4ctp5xy3O++PwIkzpoECpPCkkXdm9
	 gSFduxKvvF+q8RMZjY5IWuaUU9/lR0Fub9MDPgtgYbTRzWOGOhvVaeoO+9u8xJgCjzGag
	 05iwwmBWxNTNeo/Z+hVinQvH+kuf699hmDkYPSxNGdB/pEeCRYf1ijldro5gR0I9LqxVX
	 eM90DO9T26cF2nJ0LAVDram5pazK4o0Lmkx3D60AGUfG+IeUCXM9bZvsKfLh36DGbtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427804;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=H/D4Cdki0ehmhn6TO3QEMGb1uLmxM6NTbu8CfpQPhYA=;
	b=B+CyuxV4J2LO21dstDkZ+HxiP+tYmBkicLij9wPPdLzoWPx3gBLAeYs/70NyBv1/1Y82
	 MkbS9IyCv4Nwc71Mf60+qAqOPxYDJMZDprAwnpZf8ik3D/vl3n1ba4r9qUpCfwrmbHDbc
	 d2iEdPxem4e03jtti02M49OaRiJdRrIdRUe7gT5HjjDYxetbhDnMKBecjTeAph65G4Ye4
	 qgQhGCeG1UMIO2Z8AHGXMUsQmnNrf2sjbQ5rUvS2VL+u5pS0No/qoV4Mwj8M27RuPtp9x
	 EozbEf4eZNtD/e86r9od9+a+Uid5fGGVwoGnDoBFQHlmXcfmpZ7aU5DWw6elkSebflQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghRRR0on;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7C9606A698;
	Wed, 16 Dec 2026 13:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghRRR0on
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE07F1F01562;
	Wed, 16 Dec 2026 13:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427803;
	bh=H/D4Cdki0ehmhn6TO3QEMGb1uLmxM6NTbu8CfpQPhYA=;
	h=Date:From:To:Cc:Subject;
	b=ghRRR0onGvFzbn11pqy6hAeFsNXSlgzHIvfCyE3ftDcyW+caYIOvkisjJLwtl5ONd
	 uIPvBtCBLxgqTlrg7a35r7acUZEu4D/OjxOYK/oRqJD9atE0kOURIefsLqI6DmYdmU
	 OkbiSZwAuE0DF/2T/UKD+m9Bec4jqj+LZC9LLuUaVJbb2yeTc+QNhpVys1q9WSHJsj
	 T21qRffU3uM8ul4ixUWgFwKDBiNPiwBitdnI54GQFcPVt7F1pXmxJZXt5j3yHlL0Ex
	 gKMK2h9nD4KC02WbxwVFErroA509QaEMV8ZsuC9wOBnDb3gW9eQHXNfhE5tCnG2GHB
	 XSdiYx8E2tjCg==
Date: Wed, 16 Dec 2026 13:29:59 +0000
From: Mark Brown <broonie@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: linux-next: manual merge of the block tree with the mm tree
Message-ID: <ayKSV6jEDf_qT_jV@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="KxvzvzVjavbLtdRd"
Content-Disposition: inline


--KxvzvzVjavbLtdRd
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the block tree got a conflict in:

  .mailmap

between commit:

  a1a23fafd3f83 ("mailmap: map old mail addresses of active MM contributors=
")

=66rom the mm tree and commit:

  945b30814fc95 ("MAINTAINERS: update my email address")

=66rom the block tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined .mailmap
index a92f0d947b7b4,b7067fb67d10f..0000000000000
--- a/.mailmap
+++ b/.mailmap
@@@ -80,7 -80,6 +80,7 @@@ Aloka Dixit <quic_alokad@quicinc.com> <
  Alvin =C5=A0ipraga <alvin.sipraga@analog.com> <alsi@bang-olufsen.dk>
  Al Viro <viro@ftp.linux.org.uk>
  Al Viro <viro@zenIV.linux.org.uk>
 +Alistair Popple <apopple@nvidia.com> <alistair@popple.id.au>
  Amit Blay <quic_ablay@quicinc.com> <ablay@codeaurora.org>
  Amit Nischal <quic_anischal@quicinc.com> <anischal@codeaurora.org>
  Andi Kleen <ak@linux.intel.com> <ak@suse.de>
@@@ -98,14 -97,12 +98,14 @@@ Andrew Jones <andrew.jones@linux.dev> <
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
  Andr=C3=A9 Almeida <andrealmeid@igalia.com> <andrealmeid@collabora.com>
@@@ -117,7 -114,6 +117,7 @@@ Andy Shevchenko <andy@kernel.org> <ext-
  Andy Yan <andyshrk@163.com> <andy.yan@rock-chips.com>
  Anilkumar Kolli <quic_akolli@quicinc.com> <akolli@codeaurora.org>
  Anirudh Ghayal <quic_aghayal@quicinc.com> <aghayal@codeaurora.org>
 +Anshuman Khandual <anshuman.khandual@arm.com> <khandual@linux.vnet.ibm.co=
m>
  Antoine Tenart <atenart@kernel.org> <antoine.tenart@bootlin.com>
  Antoine Tenart <atenart@kernel.org> <antoine.tenart@free-electrons.com>
  Antonio Ospite <ao2@ao2.it> <ao2@amarulasolutions.com>
@@@ -133,7 -129,6 +133,7 @@@ Ard Biesheuvel <ardb@kernel.org> <ard.b
  Arnaud Patard <arnaud.patard@rtp-net.org>
  Arnd Bergmann <arnd@arndb.de>
  Arun Kumar Neelakantam <quic_aneela@quicinc.com> <aneela@codeaurora.org>
 +Asaf Nuri Bertizlio=C4=9Flu <asafbertizlioglu@gmail.com> <ycistak@gmail.c=
om>
  Asahi Lina <lina+kernel@asahilina.net> <lina@asahilina.net>
  Ashok Raj Nagarajan <quic_arnagara@quicinc.com> <arnagara@codeaurora.org>
  Ashwin Chaugule <quic_ashwinc@quicinc.com> <ashwinc@codeaurora.org>
@@@ -148,9 -143,6 +148,9 @@@ Avri Altman <avri.altman@sandisk.com> <
  Axel Dyks <xl@xlsigned.net>
  Axel Lin <axel.lin@gmail.com>
  Balakrishna Godavarthi <quic_bgodavar@quicinc.com> <bgodavar@codeaurora.o=
rg>
 +Balbir Singh <balbirs@nvidia.com> <balbir@in.ibm.com>
 +Balbir Singh <balbirs@nvidia.com> <balbir@linux.vnet.ibm.com>
 +Balbir Singh <balbirs@nvidia.com> <sblbir@amazon.com>
  Banajit Goswami <quic_bgoswami@quicinc.com> <bgoswami@codeaurora.org>
  Baochen Qiang <baochen.qiang@oss.qualcomm.com> <bqiang@codeaurora.org>
  Baochen Qiang <baochen.qiang@oss.qualcomm.com> <quic_bqiang@quicinc.com>
@@@ -198,9 -190,7 +198,9 @@@ Boris Brezillon <bbrezillon@kernel.org
  Bradley Morgan <bradley.morgan@linux.dev> <brads@mainlining.org>
  Bradley Morgan <bradley.morgan@linux.dev> <include@grrlz.net>
  Brendan Higgins <brendan.higgins@linux.dev> <brendanhiggins@google.com>
 +Brendan Jackman <brendan.jackman@linux.dev> <brendan.jackman@arm.com>
  Brendan Jackman <brendan.jackman@linux.dev> <jackmanb@google.com>
 +Breno Leitao <leitao@debian.org> <leitao@linux.vnet.ibm.com>
  Brian Avery <b.avery@hp.com>
  Brian Cain <bcain@kernel.org> <brian.cain@oss.qualcomm.com>
  Brian Cain <bcain@kernel.org> <bcain@quicinc.com>
@@@ -224,17 -214,10 +224,17 @@@ Chao Yu <chao@kernel.org> <chao2.yu@sam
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
@@@ -249,13 -232,6 +249,13 @@@ Christophe Ricard <christophe.ricard@gm
  Christopher Obbard <chris.obbard@oss.qualcomm.com> <chris.obbard@collabor=
a.com>
  Christopher Obbard <chris.obbard@oss.qualcomm.com> <christopher.obbard@li=
naro.org>
  Christoph Hellwig <hch@lst.de>
 +Christoph Hellwig <hch@lst.de> <hch@sgi.com>
 +Christoph Hellwig <hch@lst.de> <hch@tuxera.com>
 +Christoph Lameter <cl@gentwo.org> <cl@linux-foundation.org>
 +Christoph Lameter <cl@gentwo.org> <cl@linux.com>
 +Christoph Lameter <cl@gentwo.org> <clameter@sgi.com>
 +Christoph Lameter <cl@gentwo.org> <clameter@engr.sgi.com>
 +Christoph Lameter <cl@gentwo.org> <christoph@lameter.com>
  Christoph Manszewski <c.manszewski@gmail.com> <christoph.manszewski@intel=
=2Ecom>
  Christoph Paasch <cpaasch@openai.com> <christoph.paasch@gmail.com>
  Christoph Paasch <cpaasch@openai.com> <christoph.paasch@student.uclouvain=
=2Ebe>
@@@ -264,7 -240,6 +264,7 @@@ Christoph Paasch <cpaasch@openai.com> <
  Chuck Lever <cel@kernel.org> <chuck.lever@oracle.com>
  Chuck Lever <cel@kernel.org> <cel@netapp.com>
  Chuck Lever <cel@kernel.org> <cel@citi.umich.edu>
 +Chunkai Deng <chunkai.deng@oss.qualcomm.com> <quic_chunkaid@quicinc.com>
  Claudiu Beznea <claudiu.beznea@tuxon.dev> <claudiu.beznea@microchip.com>
  Cl=C3=A9ment L=C3=A9ger <clement.leger@linux.dev> <cleger@kalray.eu>
  Cl=C3=A9ment L=C3=A9ger <clement.leger@linux.dev> <clement.leger@bootlin.=
com>
@@@ -296,30 -271,21 +296,30 @@@ Darrick J. Wong <djwong@kernel.org> <dj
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
  Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com> <dikshita@codeaurora=
=2Eorg>
  Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com> <quic_dikshita@quici=
nc.com>
@@@ -352,7 -318,6 +352,7 @@@ Eugen Hristev <ehristev@kernel.org> <eu
  Eugen Hristev <ehristev@kernel.org> <eugen.hristev@collabora.com>
  Evgeniy Polyakov <johnpol@2ka.mipt.ru>
  Ezequiel Garcia <ezequiel@vanguardiasur.com.ar> <ezequiel@collabora.com>
 +Faisal Hassan <faisal.hassan@oss.qualcomm.com> <quic_faisalh@quicinc.com>
  Faith Ekstrand <faith.ekstrand@collabora.com> <jason@jlekstrand.net>
  Faith Ekstrand <faith.ekstrand@collabora.com> <jason.ekstrand@intel.com>
  Faith Ekstrand <faith.ekstrand@collabora.com> <jason.ekstrand@collabora.c=
om>
@@@ -398,8 -363,6 +398,8 @@@ Guilherme G. Piccoli <kernel@gpiccoli.n
  Guilherme G. Piccoli <kernel@gpiccoli.net> <gpiccoli@canonical.com>
  Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com> <gokulsri@codeaurora.=
org>
  Govindaraj Saminathan <quic_gsamin@quicinc.com> <gsamin@codeaurora.org>
 +Gregory Price <gourry@gourry.net> <gourry.memverge@gmail.com>
 +Gregory Price <gourry@gourry.net> <gregory.price@memverge.com>
  Guo Ren <guoren@kernel.org> <guoren@linux.alibaba.com>
  Guo Ren <guoren@kernel.org> <ren_guo@c-sky.com>
  Guodong Xu <guodong.xu@linux.dev> <docular.xu@gmail.com>
@@@ -425,10 -388,8 +425,10 @@@ Hans Verkuil <hverkuil@kernel.org> <han
  Hao Ge <hao.ge@linux.dev> <gehao@kylinos.cn>
  Haowen Bai <baihaowen88@gmail.com> <baihaowen@meizu.com>
  Haowen Bai <baihaowen88@gmail.com> <calvin.bai@ugreen.com>
 -Harry Yoo <harry.yoo@oracle.com> <42.hyeyoo@gmail.com>
 +Harry Yoo <harry@kernel.org> <42.hyeyoo@gmail.com>
  Harry Yoo <harry@kernel.org> <harry.yoo@oracle.com>
 +Harry Yoo <harry@kernel.org> <hyeonggon.yoo@sk.com>
 +Harshitha Prem <harshitha.prem@oss.qualcomm.com> <quic_hprem@quicinc.com>
  Heiko Carstens <hca@linux.ibm.com> <h.carstens@de.ibm.com>
  Heiko Carstens <hca@linux.ibm.com> <heiko.carstens@de.ibm.com>
  Heiko Stuebner <heiko@sntech.de> <heiko.stuebner@bqreaders.com>
@@@ -440,22 -401,10 +440,22 @@@ Henrik Rydberg <rydberg@bitmath.org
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
 +Icenowy Zheng <uwu@icenowy.me> <zhengxingda@iscas.ac.cn>
 +Icenowy Zheng <uwu@icenowy.me> <icenowy@aosc.io>
 +Icenowy Zheng <uwu@icenowy.me> <icenowy@aosc.xyz>
 +Icenowy Zheng <uwu@icenowy.me> <icenowy@sipeed.com>
  Ignat Korchagin <ignat@linux.win> <ignat@cloudflare.com>
  Igor Korotin <igor.korotin@linux.dev> <igor.korotin.linux@gmail.com>
  Ike Panhc <ikepanhc@gmail.com> <ike.pan@canonical.com>
 +Ingo Molnar <mingo@kernel.org> <mingo@elte.hu>
  J. Bruce Fields <bfields@fieldses.org> <bfields@redhat.com>
  J. Bruce Fields <bfields@fieldses.org> <bfields@citi.umich.edu>
  Jacob Shin <Jacob.Shin@amd.com>
@@@ -486,7 -435,6 +486,7 @@@ Jason Wang <jasowangio@gmail.com> <jaso
  Jason Xing <kerneljasonxing@gmail.com>  <kernelxing@tencent.com>
  <javier@osg.samsung.com> <javier.martinez@collabora.co.uk>
  Javi Merino <javi.merino@kernel.org> <javi.merino@arm.com>
 +Javier Carrasco <javier.carrasco.cruz@gmail.com> <javier.carrasco@wolfvis=
ion.net>
  Jayachandran C <c.jayachandran@gmail.com> <jayachandranc@netlogicmicro.co=
m>
  Jayachandran C <c.jayachandran@gmail.com> <jchandra@broadcom.com>
  Jayachandran C <c.jayachandran@gmail.com> <jchandra@digeo.com>
@@@ -521,8 -469,6 +521,8 @@@ Jesse Brandeburg <jbrandeb@kernel.org>=20
  Jessica Zhang <jesszhan0024@gmail.com> <jesszhan@codeaurora.org>
  Jessica Zhang <jesszhan0024@gmail.com> <quic_jesszhan@quicinc.com>
  Jessica Zhang <jesszhan0024@gmail.com> <jessica.zhang@oss.qualcomm.com>
 +Jie Gan <jie.gan@oss.qualcomm.com> <quic_jiegan@quicinc.com>
 +Jie Zhang <jie.zhang@oss.qualcomm.com> <quic_jiezh@quicinc.com>
  Jilai Wang <quic_jilaiw@quicinc.com> <jilaiw@codeaurora.org>
  Jiri Kosina <jikos@kernel.org> <jikos@jikos.cz>
  Jiri Kosina <jikos@kernel.org> <jkosina@suse.cz>
@@@ -542,11 -488,6 +542,11 @@@ Joe Damato <joe@dama.to> <jdamato@fastl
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
@@@ -561,10 -502,12 +561,12 @@@ Jonas Gorski <jonas.gorski@gmail.com> <
  Jonathan Cameron <jic23@kernel.org> <jonathan.cameron@huawei.com>
  Jordan Crouse <jordan@cosmicpenguin.net> <jcrouse@codeaurora.org>
  Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com> <jorge.ramirez-ortiz=
@linaro.org>
- Josef Bacik <josef@toxicpanda.com> <jbacik@fb.com>
- Josef Bacik <josef@toxicpanda.com> <jbacik@fusionio.com>
- Josef Bacik <josef@toxicpanda.com> <jbacik@redhat.com>
- Josef Bacik <josef@toxicpanda.com> <josef@redhat.com>
+ Josef Bacik <josef@bacik.io> <jbacik@fb.com>
+ Josef Bacik <josef@bacik.io> <jbacik@fusionio.com>
+ Josef Bacik <josef@bacik.io> <jbacik@redhat.com>
+ Josef Bacik <josef@bacik.io> <josef@redhat.com>
+ Josef Bacik <josef@bacik.io> <josef@toxicpanda.com>
+ Josef Bacik <josef@bacik.io> <jwhiter@redhat.com>
  <josh@joshtriplett.org> <josh@freedesktop.org>
  <josh@joshtriplett.org> <josh@kernel.org>
  <josh@joshtriplett.org> <josht@linux.vnet.ibm.com>
@@@ -582,15 -525,11 +584,15 @@@ Justin Iurman <justin.iurman@gmail.com
  Imre Kaloz <kaloz@kernel.org> <kaloz@openwrt.org>
  Ira Weiny <iweiny@kernel.org> <ira.weiny@intel.com>
  Iskren Chernev <me@iskren.info> <iskren.chernev@gmail.com>
 +Kairui Song <kasong@tencent.com> <kasong@redhat.com>
  Kalle Valo <kvalo@kernel.org> <kvalo@codeaurora.org>
  Kalle Valo <kvalo@kernel.org> <quic_kvalo@quicinc.com>
  Kalyan Thota <quic_kalyant@quicinc.com> <kalyan_t@codeaurora.org>
 -Karthikeyan Periyasamy <quic_periyasa@quicinc.com> <periyasa@codeaurora.o=
rg>
 +Kang Yang <kang.yang@oss.qualcomm.com> <quic_kangyang@quicinc.com>
 +Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com> <periyas=
a@codeaurora.org>
 +Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com> <quic_pe=
riyasa@quicinc.com>
  Kathiravan T <quic_kathirav@quicinc.com> <kathirav@codeaurora.org>
 +Kavita Kavita <kavita.kavita@oss.qualcomm.com> <quic_kkavita@quicinc.com>
  Kay Sievers <kay.sievers@vrfy.org>
  Kees Cook <kees@kernel.org> <kees.cook@canonical.com>
  Kees Cook <kees@kernel.org> <keescook@chromium.org>
@@@ -669,7 -608,6 +671,7 @@@ Lorenzo Stoakes <ljs@kernel.org> <loren
  Luca Ceresoli <luca.ceresoli@bootlin.com> <luca@lucaceresoli.net>
  Luca Weiss <luca@lucaweiss.eu> <luca@z3ntu.xyz>
  Lucas De Marchi <demarchi@kernel.org> <lucas.demarchi@intel.com>
 +Luiz Capitulino <luiz.capitulino@linux.dev> <lcapitulino@mandriva.com.br>
  Luiz Capitulino <luiz.capitulino@linux.dev> <lcapitulino@redhat.com>
  Luiz Capitulino <luiz.capitulino@linux.dev> <luizcap@amazon.com>
  Luiz Capitulino <luiz.capitulino@linux.dev> <luizcap@redhat.com>
@@@ -753,7 -691,6 +755,7 @@@ Michael Chan <michael.chan@broadcom.com
  Michael Grzeschik <mgr@kernel.org> <m.grzeschik@pengutronix.de>
  Michael Grzeschik <mgr@kernel.org> <mgr@pengutronix.de>
  Michael Riesch <michael.riesch@collabora.com> <michael.riesch@wolfvision.=
net>
 +Michal Hocko <mhocko@suse.com> <mhocko@suse.cz>
  Michal Simek <michal.simek@amd.com> <michal.simek@xilinx.com>
  Michel D=C3=A4nzer <michel@tungstengraphics.com>
  Michel Lespinasse <michel@lespinasse.org>
@@@ -765,9 -702,7 +767,9 @@@ Mika Westerberg <westeri@kernel.org> <m
  Mike Leach <mike.leach@arm.com> <mike.leach@linaro.org>
  Mike Rapoport <rppt@kernel.org> <mike@compulab.co.il>
  Mike Rapoport <rppt@kernel.org> <mike.rapoport@gmail.com>
 +Mike Rapoport <rppt@kernel.org> <mike.rapoport@ravellosystems.com>
  Mike Rapoport <rppt@kernel.org> <rppt@linux.ibm.com>
 +Mike Rapoport <rppt@kernel.org> <rppt@linux.vnet.ibm.com>
  Mike Tipton <quic_mdtipton@quicinc.com> <mdtipton@codeaurora.org>
  Miodrag Dinic <miodrag.dinic@mips.com> <miodrag.dinic@imgtec.com>
  Miquel Raynal <miquel.raynal@bootlin.com> <miquel.raynal@free-electrons.c=
om>
@@@ -777,7 -712,6 +779,7 @@@ Morten Welinder <terra@gnome.org
  Morten Welinder <welinder@anemone.rentec.com>
  Morten Welinder <welinder@darter.rentec.com>
  Morten Welinder <welinder@troll.com>
 +Muhammad Usama Anjum <usama.anjum@arm.com> <musamaanjum@gmail.com>
  Muhammad Usama Anjum <usama.anjum@arm.com> <usama.anjum@collabora.com>
  Mukesh Ojha <quic_mojha@quicinc.com> <mojha@codeaurora.org>
  Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com> <msavaliy@codeau=
rora.org>
@@@ -815,7 -749,6 +817,7 @@@ Nicolas Saenz Julienne <nsaenz@kernel.o
  Nicolas Saenz Julienne <nsaenz@kernel.org> <nsaenzjulienne@suse.com>
  Nicolas Schier <nsc@kernel.org> <n.schier@avm.de>
  Nicolas Schier <nsc@kernel.org> <nicolas@fjasle.eu>
 +Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> <quic_nihalkum@quicinc.c=
om>
  Niklas S=C3=B6derlund <niklas.soderlund+renesas@ragnatech.se>
  Nikolay Aleksandrov <razor@blackwall.org> <naleksan@redhat.com>
  Nikolay Aleksandrov <razor@blackwall.org> <nikolay@redhat.com>
@@@ -836,16 -769,9 +838,16 @@@ Oliver Upton <oupton@kernel.org> <oupto
  Oliver Upton <oupton@kernel.org> <oliver.upton@linux.dev>
  Ondrej Mosn=C3=A1=C4=8Dek <omosnacek@gmail.com> <omosnace@redhat.com>
  Ond=C5=99ej Jirman <megi@xff.cz> <megous@megous.com>
 +Oscar Salvador <osalvador@suse.de> <osalvador.vilardaga@gmail.com>
 +Oscar Salvador <osalvador@suse.de> <osalvador@techadventures.net>
  Oza Pawandeep <quic_poza@quicinc.com> <poza@codeaurora.org>
 +P Praneesh <praneesh.p@oss.qualcomm.com> <ppranees@codeaurora.org>
 +P Praneesh <praneesh.p@oss.qualcomm.com> <quic_ppranees@quicinc.com>
  Pali Roh=C3=A1r <pali@kernel.org> <pali.rohar@gmail.com>
  Paolo 'Blaisorblade' Giarrusso <blaisorblade@yahoo.it>
 +Pasha Tatashin <tatashin@kernel.org> <pasha.tatashin@oracle.com>
 +Pasha Tatashin <tatashin@kernel.org> <pavel.tatashin@microsoft.com>
 +Pasha Tatashin <tatashin@kernel.org> <pasha.tatashin@soleen.com>
  Patrick Mochel <mochel@digitalimplant.org>
  Paul Burton <paulburton@kernel.org> <paul.burton@imgtec.com>
  Paul Burton <paulburton@kernel.org> <paul.burton@mips.com>
@@@ -864,25 -790,18 +866,25 @@@ Paulo Alcantara <pc@manguebit.org> <pal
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
  Pierre-Louis Bossart <pierre-louis.bossart@linux.dev> <pierre-louis.bossa=
rt@linux.intel.com>
 +PJ Waskiewicz <ppwaskie@kernel.org> <pwaskiewicz@jumptrading.com>
 +PJ Waskiewicz <ppwaskie@kernel.org> <peter.p.waskiewicz.jr@intel.com>
 +PJ Waskiewicz <ppwaskie@kernel.org> <pjwaskiewicz@gmail.com>
  Pratyush Anand <pratyush.anand@gmail.com> <pratyush.anand@st.com>
  Pratyush Yadav <pratyush@kernel.org> <ptyadav@amazon.de>
  Praveen BP <praveenbp@ti.com>
  Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com> <pradeepc@codeaurora.o=
rg>
 +Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com> <quic_pkumpatl@quicinc=
=2Ecom>
  Prasad Sodagudi <quic_psodagud@quicinc.com> <psodagud@codeaurora.org>
 +Prashanth K <prashanth.k@oss.qualcomm.com> <quic_prashk@quicinc.com>
  Punit Agrawal <punitagrawal@gmail.com> <punit.agrawal@arm.com>
  Puranjay Mohan <puranjay@kernel.org> <puranjay12@gmail.com>
  Qais Yousef <qyousef@layalina.io> <qais.yousef@imgtec.com>
@@@ -897,7 -816,6 +899,7 @@@ Radu Rendec <radu@rendec.net> <radu.ren
  Radu Rendec <radu@rendec.net> <rrendec@redhat.com>
  Rae Moar <raemoar63@gmail.com> <rmoar@google.com>
  Rafael J. Wysocki <rjw@rjwysocki.net> <rjw@sisk.pl>
 +Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com> <quic_rajkbhag@quicinc.com>
  Rajeev Nandan <quic_rajeevny@quicinc.com> <rajeevny@codeaurora.org>
  Rajendra Nayak <quic_rjendra@quicinc.com> <rnayak@codeaurora.org>
  Rajeshwari Ravindra Kamble <quic_rkambl@quicinc.com> <rkambl@codeaurora.o=
rg>
@@@ -925,12 -843,6 +927,12 @@@ Richard Leitner <richard.leitner@linux.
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
@@@ -952,8 -864,8 +954,8 @@@ Sachin P Sant <ssant@in.ibm.com
  Sai Prakash Ranjan <quic_saipraka@quicinc.com> <saiprakash.ranjan@codeaur=
ora.org>
  Sai Teja Aluvala <aluvala.sai.teja@intel.com> <quic_saluvala@quicinc.com>
  Sakari Ailus <sakari.ailus@linux.intel.com> <sakari.ailus@iki.fi>
 -Sam Protsenko <semen.protsenko@linaro.org>
 -Sam Protsenko <semen.protsenko@linaro.org> <semen.protsenko@globallogic.c=
om>
 +Sam Protsenko <joe.skb7@gmail.com> <semen.protsenko@linaro.org>
 +Sam Protsenko <joe.skb7@gmail.com> <semen.protsenko@globallogic.com>
  Sam Ravnborg <sam@mars.ravnborg.org>
  Samuel Kayode <samkay014@gmail.com> <samuel.kayode@savoirfairelinux.com>
  Sankeerth Billakanti <quic_sbillaka@quicinc.com> <sbillaka@codeaurora.org>
@@@ -962,7 -874,6 +964,7 @@@ Santosh Shilimkar <ssantosh@kernel.org
  Sarangdhar Joshi <spjoshi@codeaurora.org>
  Saravana Kannan <saravanak@kernel.org> <skannan@codeaurora.org>
  Saravana Kannan <saravanak@kernel.org> <saravanak@google.com>
 +Sarika Sharma <sarika.sharma@oss.qualcomm.com> <quic_sarishar@quicinc.com>
  Sascha Hauer <s.hauer@pengutronix.de>
  Sasha Finkelstein <k@chaosmail.tech> <fnkl.kernel@gmail.com>
  Sahitya Tummala <quic_stummala@quicinc.com> <stummala@codeaurora.org>
@@@ -992,7 -903,6 +994,7 @@@ Shannon Nelson <sln@onemain.com> <snels
  Shannon Nelson <sln@onemain.com> <shannon.nelson@intel.com>
  Shannon Nelson <sln@onemain.com> <shannon.nelson@oracle.com>
  Sharath Chandra Vurukala <quic_sharathv@quicinc.com> <sharathv@codeaurora=
=2Eorg>
 +Shazad Hussain <shazad.hussain@oss.qualcomm.com> <quic_shazhuss@quicinc.c=
om>
  Shiraz Hashim <shiraz.linux.kernel@gmail.com> <shiraz.hashim@st.com>
  Shuah Khan <shuah@kernel.org> <shuahkhan@gmail.com>
  Shuah Khan <shuah@kernel.org> <shuah.khan@hp.com>
@@@ -1043,9 -953,7 +1045,9 @@@ Sudarshan Rajagopalan <quic_sudaraja@qu
  Sudeep Holla <sudeep.holla@kernel.org> Sudeep KarkadaNagesha <sudeep.kark=
adanagesha@arm.com>
  Sudeep Holla <sudeep.holla@kernel.org> <sudeep.holla@arm.com>
  Sumit Garg <sumit.garg@kernel.org> <sumit.garg@linaro.org>
 -Sumit Semwal <sumit.semwal@ti.com>
 +Sumit Kumar <sumit.kumar@oss.qualcomm.com> <quic_sumk@quicinc.com>
 +Sumit Semwal <sumits@kernel.org> <sumit.semwal@linaro.org>
 +Sumit Semwal <sumits@kernel.org> <sumit.semwal@ti.com>
  Surabhi Vishnoi <quic_svishnoi@quicinc.com> <svishnoi@codeaurora.org>
  Sven Eckelmann <sven@narfation.org> <seckelmann@datto.com>
  Sven Eckelmann <sven@narfation.org> <sven.eckelmann@gmx.de>
@@@ -1056,8 -964,7 +1058,8 @@@ Sven Peter <sven@kernel.org> <sven@sven
  Szymon Wilczek <swilczek.lx@gmail.com> <szymonwilczek@gmx.com>
  Takashi YOSHII <takashi.yoshii.zj@renesas.com>
  Tamir Duberstein <tamird@kernel.org> <tamird@gmail.com>
 -Tamizh Chelvam Raja <quic_tamizhr@quicinc.com> <tamizhr@codeaurora.org>
 +Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com> <tamizhr@codeaurora.or=
g>
 +Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com> <quic_tamizhr@quicinc.=
com>
  Taniya Das <taniya.das@oss.qualcomm.com> <quic_tdas@quicinc.com>
  Taniya Das <taniya.das@oss.qualcomm.com> <tdas@codeaurora.org>
  Tanzir Hasan <tanzhasanwork@gmail.com> <tanzirh@google.com>
@@@ -1069,7 -976,6 +1071,7 @@@ Thomas K=C3=B6rper <socketcan@esd.eu> <thom
  Thomas Pedersen <twp@codeaurora.org>
  Thorsten Blum <blum@kernel.org> <thorsten.blum@toblux.com>
  Thorsten Blum <blum@kernel.org> <thorsten.blum@linux.dev>
 +Tianyi Gao <tianyi.gao@linux.dev> <tianyi@cloudflare.com>
  Tiezhu Yang <yangtiezhu@loongson.cn> <kernelpatch@126.com>
  Tingwei Zhang <quic_tingwei@quicinc.com> <tingwei@codeaurora.org>
  Tirupathi Reddy <quic_tirupath@quicinc.com> <tirupath@codeaurora.org>
@@@ -1097,7 -1003,6 +1099,7 @@@ Tzung-Bi Shih <tzungbi@kernel.org> <tzu
  Ulf Hansson <ulfh@kernel.org> <ulf.hansson@linaro.org>
  Ulf Hansson <ulfh@kernel.org> <ulf.hansson@stericsson.com>
  Umang Jain <uajain@igalia.com> <umang.jain@ideasonboard.com>
 +Usama Arif <usama.arif@linux.dev> <usama.arif@bytedance.com>
  Uwe Kleine-K=C3=B6nig <ukleinek@informatik.uni-freiburg.de>
  Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com> <ukleinek@baylibre.c=
om>
  Uwe Kleine-K=C3=B6nig <u.kleine-koenig@pengutronix.de>
@@@ -1121,7 -1026,6 +1123,7 @@@ Veera Sundaram Sankaran <quic_veeras@qu
  Veerabhadrarao Badiganti <quic_vbadigan@quicinc.com> <vbadigan@codeaurora=
=2Eorg>
  Venkateswara Naralasetty <quic_vnaralas@quicinc.com> <vnaralas@codeaurora=
=2Eorg>
  Viacheslav Bocharov <v@baodeep.com> <adeep@lexina.in>
 +Vignesh Viswanathan <vignesh.viswanathan@oss.qualcomm.com> <quic_viswanat=
@quicinc.com>
  Vikash Garodia <vikash.garodia@oss.qualcomm.com> <vgarodia@codeaurora.org>
  Vikash Garodia <vikash.garodia@oss.qualcomm.com> <quic_vgarodia@quicinc.c=
om>
  Vincent Mailhol <mailhol@kernel.org> <mailhol.vincent@wanadoo.fr>
@@@ -1144,36 -1048,27 +1146,36 @@@ Wang Yibo <wangyibo@kylinos.cn> <szwyb1
  WangYuli <wangyuli@aosc.io> <wangyl5933@chinaunicom.cn>
  WangYuli <wangyuli@aosc.io> <wangyuli@deepin.org>
  Wei Wang <weiwan@google.com> <weibunny@fb.com>
 +Wei Yang <richard.weiyang@gmail.com> <richard.weiyang@linux.alibaba.com>
 +Wei Yang <richard.weiyang@gmail.com> <richardw.yang@linux.intel.com>
 +Wei Yang <richard.weiyang@gmail.com> <weiyang@linux.vnet.ibm.com>
 +Wei Zhang <wei.zhang@oss.qualcomm.com> <quic_stonez@quicinc.com>
  Weiwen Hu <huweiwen@linux.alibaba.com> <sehuww@mail.scut.edu.cn>
  WeiXiong Liao <gmpy.liaowx@gmail.com> <liaoweixiong@allwinnertech.com>
  Wen Gong <quic_wgong@quicinc.com> <wgong@codeaurora.org>
 +Wenmeng Liu <wenmeng.liu@oss.qualcomm.com> <quic_wenmliu@quicinc.com>
  Wesley Cheng <quic_wcheng@quicinc.com> <wcheng@codeaurora.org>
  Will Deacon <will@kernel.org> <will.deacon@arm.com>
  Wolfram Sang <wsa@kernel.org> <w.sang@pengutronix.de>
  Wolfram Sang <wsa@kernel.org> <wsa@the-dreams.de>
  Xu Xin <xu.xin@linux.dev> <xu.xin16@zte.com.cn>
  Xu Xin <xu.xin@linux.dev> xu xin <cgel.zte@gmail.com>
 +Yadu M G <yadu.mg@oss.qualcomm.com> <quic_ymg@quicinc.com>
  Yakir Yang <kuankuan.y@gmail.com> <ykk@rock-chips.com>
  Yanteng Si <si.yanteng@linux.dev> <siyanteng@loongson.cn>
  Ying Huang <huang.ying.caritas@gmail.com> <ying.huang@intel.com>
 +Yingying Tang <yingying.tang@oss.qualcomm.com> <quic_yintang@quicinc.com>
  Yixun Lan <dlan@kernel.org> <dlan@gentoo.org>
  Yixun Lan <dlan@kernel.org> <yixun.lan@amlogic.com>
  Yosry Ahmed <yosry@kernel.org> <yosryahmed@google.com>
  Yosry Ahmed <yosry@kernel.org> <yosry.ahmed@linux.dev>
 +Yu Zhang(Yuriy) <yu.zhang@oss.qualcomm.com> <quic_yuzha@quicinc.com>
  Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com> <quic_yuanfang@quicinc.c=
om>
  Yu-Chun Lin <eleanor.lin@realtek.com> <eleanor15x@gmail.com>
  Yusuke Goda <goda.yusuke@renesas.com>
  Zack Rusin <zack.rusin@broadcom.com> <zackr@vmware.com>
  Zhu Yanjun <zyjzyj2000@gmail.com> <yanjunz@nvidia.com>
 +Zi Yan <ziy@nvidia.com> <zi.yan@cs.rutgers.edu>
  Zijun Hu <zijun.hu@oss.qualcomm.com> <quic_zijuhu@quicinc.com>
  Zijun Hu <zijun.hu@oss.qualcomm.com> <zijuhu@codeaurora.org>
  Zijun Hu <zijun_hu@htc.com>

--KxvzvzVjavbLtdRd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsiklYACgkQJNaLcl1U
h9D5Fgf9G7C0u9lGaBHP+ediXnBEywwxU+it7tJl5oZZT9GCFttAoBUHlcmIWAKi
EiZtGgPQ+HNI/C5tTW+GUiHae2Nl9nEXOGbfIVpXpK5D4yRE9JG8qVnre5cK+wcS
XSsR2p5gZvwmrzKCYFjhWT+VClZBtqF1LOP9QZkUwMZtKSsmyV6Djk8f729M23Gv
ABdqnc1q3K0fJJd6afjUk37eNH/MJZ1697QwyNkRQM+Z/Ywa/XT9eoS6jwyPFZI7
L9x9dtD1oSXM7rPJ0RXGhR7YyJrMyrNi413kcQ6bOddjw8+0MWVDVzdMwQEJYPxc
Lmp52U4HpP2iLujUoREjBox25wxyAA==
=QlAM
-----END PGP SIGNATURE-----

--KxvzvzVjavbLtdRd--
